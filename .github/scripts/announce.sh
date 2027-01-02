#!/usr/bin/env bash
# Announce a published blog post on Bluesky (as a thread with the summary),
# Mastodon and LinkedIn via Buffer, and send it to newsletter subscribers as a
# Kit broadcast.
#
# Usage: announce.sh content/blog/YYYY/MM-DD_name/index.md
#
# Env:
#   BUFFER_API_KEY  Buffer API key
#   KIT_API_KEY     Kit v4 API key
#   DRY_RUN         "true": print Buffer payloads instead of posting, and save the
#                   Kit broadcast as a draft (send yourself a test from Kit)
#   MAX_AGE_DAYS    skip posts dated longer ago than this (default: 3)
#   LIVE_TIMEOUT    seconds to wait for GitHub Pages to publish the post (default: 1800)
#
# Targets already listed in the post's `announced:` frontmatter are skipped,
# and successful targets are appended, so reruns never double-post.
set -euo pipefail

post=${1:?Usage: announce.sh path/to/index.md}
DRY_RUN=${DRY_RUN:-false}
MAX_AGE_DAYS=${MAX_AGE_DAYS:-3}
LIVE_TIMEOUT=${LIVE_TIMEOUT:-1800}
SITE=https://drmowinckels.io
REPO=${GITHUB_REPOSITORY:-drmowinckels/drmowinckels.github.io}
TARGETS=(bluesky mastodon linkedin newsletter)

fm() { yq --front-matter=extract "($1) // \"\"" "$post"; }

if [ "$(fm .draft)" = "true" ]; then
  echo "Skipping: $post is a draft"
  exit 0
fi

if [ -n "$(fm .external.url)" ]; then
  echo "Skipping: $post was published elsewhere"
  exit 0
fi

post_epoch=$(jq -n --arg d "$(fm .date | cut -c1-10)" '$d | strptime("%Y-%m-%d") | mktime')
age_days=$((($(date +%s) - post_epoch) / 86400))
if [ "$age_days" -gt "$MAX_AGE_DAYS" ] || [ "$age_days" -lt 0 ]; then
  echo "Skipping: post is ${age_days} days old (window: 0-${MAX_AGE_DAYS})"
  exit 0
fi

read -r -a done_targets <<<"$(fm '.announced // [] | join(" ")')"
is_done() { [[ " ${done_targets[*]-} " == *" $1 "* ]]; }

todo=()
for t in "${TARGETS[@]}"; do is_done "$t" || todo+=("$t"); done
if [ ${#todo[@]} -eq 0 ]; then
  echo "Skipping: already announced everywhere"
  exit 0
fi

title=$(fm .title)
page_path="blog/$(basename "$(dirname "$(dirname "$post")")")/$(fm .slug)"
url="$SITE/$page_path/"
alt=$(fm .image.alt)
tags=$(fm '.tags // [] | .[]' | jq -Rrs 'split("\n") | map(select(. != "") | if ascii_downcase == "r" then "rstats" else . end | "#" + gsub("[^A-Za-z0-9]"; "")) | reduce .[] as $t ([]; if any(.[]; ascii_downcase == ($t | ascii_downcase)) then . else . + [$t] end) | sort_by(. != "#rstats") | join(" ")')

# The site sits behind Cloudflare, which blocks CI runners, so check the deploy via GitHub instead of the URL.
git fetch -q --depth=1 origin gh-pages
if ! page=$(git show "FETCH_HEAD:$page_path/index.html" 2>/dev/null); then
  echo "::error::$page_path/index.html is not on gh-pages"
  exit 1
fi
deployed_at=$(git show -s --format=%ct FETCH_HEAD)
echo "Waiting for GitHub Pages to publish $url"
deadline=$(($(date +%s) + LIVE_TIMEOUT))
until gh api "repos/$REPO/pages/builds/latest" |
  jq -e --argjson t "$deployed_at" '.status == "built" and (.created_at | fromdate) >= $t' >/dev/null; do
  if [ "$(date +%s)" -ge "$deadline" ]; then
    echo "::error::GitHub Pages did not publish $url within ${LIVE_TIMEOUT}s"
    exit 1
  fi
  sleep 20
done
image=$(grep -o 'property="og:image" content="[^"]*"' <<<"$page" | head -1 | sed 's/.*content="//; s/"$//')
if [ -z "$image" ]; then
  echo "::error::No og:image found in $page_path/index.html"
  exit 1
fi

social_text() {
  local text limit
  case $1 in
  bluesky) text="📝 New post: $title" ;;
  *) text=$(printf '📝 New post: %s\n\n%s' "$title" "$(fm .summary)") ;;
  esac
  case $1 in
  bluesky) limit=300 ;;
  mastodon) limit=500 ;;
  *) limit=3000 ;;
  esac
  # Append post tags the text lacks, dropping trailing tags until it fits the platform limit.
  jq -rn --arg text "$text" --arg tags "$tags" --arg url "$url" --argjson limit "$limit" '
    ($text | ascii_downcase | [scan("#[a-z0-9]+")]) as $have
    | [$tags | splits(" ") | select(. != "" and ((ascii_downcase | IN($have[])) | not))] as $t
    | [range($t | length; -1; -1) | [$text, ($t[:.] | join(" ")), $url] | map(select(. != "")) | join("\n\n")]
    | map(select(length <= $limit)) | first // ($text + "\n\n" + $url)'
}

buffer() {
  local resp
  resp=$(curl -sS --fail-with-body https://api.buffer.com \
    -H "Authorization: Bearer ${BUFFER_API_KEY:?BUFFER_API_KEY not set}" \
    -H 'Content-Type: application/json' \
    -d "$1")
  if jq -e '.errors' <<<"$resp" >/dev/null; then
    echo "Buffer error: $(jq -c '.errors' <<<"$resp")" >&2
    return 1
  fi
  echo "$resp"
}

channel_ids='{"bluesky":"dry-run","mastodon":"dry-run","linkedin":"dry-run"}'
if [ "$DRY_RUN" != "true" ] || [ -n "${BUFFER_API_KEY:-}" ]; then
  org=$(buffer '{"query":"{ account { organizations { id } } }"}' |
    jq -r '.data.account.organizations[0].id')
  channel_ids=$(buffer "$(jq -n --arg org "$org" '{
    query: "query($org: OrganizationId!) { channels(input: {organizationId: $org}) { id service isDisconnected } }",
    variables: {org: $org}
  }')" | jq -c '.data.channels | map(select(.isDisconnected | not)) | map({(.service): .id}) | add // {}')
fi

post_buffer() {
  local service=$1 channel payload resp
  channel=$(jq -r --arg s "$service" '.[$s] // empty' <<<"$channel_ids")
  if [ -z "$channel" ]; then
    echo "No connected Buffer channel for $service" >&2
    return 1
  fi
  payload=$(jq -n --arg ch "$channel" --arg text "$(social_text "$service")" \
    --arg img "$image" --arg alt "$alt" '{
    query: "mutation($input: CreatePostInput!) { createPost(input: $input) { __typename ... on PostActionSuccess { post { id } } ... on MutationError { message } } }",
    variables: {input: {
      channelId: $ch, text: $text, schedulingType: "automatic", mode: "shareNow",
      assets: [{image: {url: $img, metadata: {altText: $alt}}}]
    }}
  }')
  if [ "$service" = bluesky ]; then
    payload=$(jq --arg summary "$(fm .summary)" '
      def pack($max): reduce .[] as $s ([];
        if length > 0 and ((.[-1] + " " + $s) | length) <= $max then .[-1] += " " + $s else . + [$s] end);
      . as $p | .variables.input as $in
      | [$summary | splits("(?<=[.!?])\\s+") | select(. != "")
          | if length > 300 then [splits("\\s+")] | pack(300) | .[] else . end] | pack(300)
      | map({text: ., assets: []}) as $replies
      | $p | if ($replies | length) == 0 then .
        else .variables.input.metadata.bluesky.thread = [{text: $in.text, assets: $in.assets}] + $replies end' <<<"$payload")
  fi
  if [ "$DRY_RUN" = "true" ]; then
    jq . <<<"$payload"
    return 0
  fi
  resp=$(buffer "$payload")
  if [ "$(jq -r '.data.createPost.__typename' <<<"$resp")" != "PostActionSuccess" ]; then
    echo "Buffer rejected $service post: $(jq -c '.data.createPost' <<<"$resp")" >&2
    return 1
  fi
  echo "Posted to $service: $(jq -r '.data.createPost.post.id' <<<"$resp")"
}

send_newsletter() {
  local body html payload resp send_at=null cover image=$image
  body=$(fm .summary)
  # The share card repeats the logo and title the email already shows, so send the post's own cover.
  cover=$(fm .image.path)
  if [ -n "$cover" ] && git cat-file -e "FETCH_HEAD:$page_path/$cover" 2>/dev/null; then image="$url$cover"; fi
  html=$(jq -rn --arg title "$title" --arg body "$body" --arg img "$image" --arg alt "$alt" --arg url "$url" '
    "<img src=\"" + $img + "\" alt=\"" + ($alt | @html) + "\" width=\"600\" style=\"display:block;max-width:100%;height:auto;margin:0 auto 1em;border-radius:4px\">"
    + "<h2>" + ($title | @html) + "</h2>"
    + ($body | split("\n\n") | map("<p>" + (. | @html) + "</p>") | join(""))
    + "<p style=\"text-align:center\"><a class=\"button\" href=\"" + $url + "\" style=\"display:inline-block;text-decoration:none;font-weight:600;background-color:#0e5857;color:#faf6ef;padding:12px 28px;border-radius:4px\">Read the full post</a></p>"')
  [ "$DRY_RUN" = "true" ] || send_at="\"$(date -u +%Y-%m-%dT%H:%M:%SZ)\""
  payload=$(jq -n --arg title "$title" --arg preview "$(fm .summary)" --arg img "$image" \
    --arg alt "$alt" --arg html "$html" --arg now "$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
    --argjson send_at "$send_at" '{
    subject: $title, description: $title, preview_text: $preview, content: $html,
    thumbnail_url: $img, thumbnail_alt: $alt,
    public: true, published_at: $now, send_at: $send_at
  }')
  if [ -z "${KIT_API_KEY:-}" ]; then
    if [ "$DRY_RUN" = "true" ]; then
      jq . <<<"$payload"
      return 0
    fi
    echo "KIT_API_KEY not set" >&2
    return 1
  fi
  resp=$(curl -sS --fail-with-body https://api.kit.com/v4/broadcasts \
    -H "X-Kit-Api-Key: $KIT_API_KEY" \
    -H 'Content-Type: application/json' -d "$payload") || {
    echo "Kit rejected the broadcast: $resp" >&2
    return 1
  }
  if [ "$DRY_RUN" = "true" ]; then
    echo "Kit draft broadcast $(jq -r '.broadcast.id' <<<"$resp") created; send yourself a test from Kit"
  else
    echo "Kit broadcast $(jq -r '.broadcast.id' <<<"$resp") sending"
  fi
}

failed=()
for t in "${todo[@]}"; do
  echo "--- $t"
  if [ "$t" = newsletter ]; then send_newsletter; else post_buffer "$t"; fi &&
    done_targets+=("$t") || failed+=("$t")
done

if [ "$DRY_RUN" != "true" ] && [ ${#done_targets[@]} -gt 0 ]; then
  list=$(printf '%s, ' "${done_targets[@]}")
  sed -i.bak '2,/^---$/{/^announced:/d;}' "$post" && rm "$post.bak"
  sed -i.bak "1a\\
announced: [${list%, }]
" "$post" && rm "$post.bak"
fi

if [ ${#failed[@]} -gt 0 ]; then
  echo "::error::Failed targets: ${failed[*]}"
  exit 1
fi
