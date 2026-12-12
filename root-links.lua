-- Quarto resolves "/x" against the project root and writes it back relative
-- to the document ("../../../../x"). On the site "/" is the site root, so a
-- link that climbs exactly to the project root becomes "/x" again.

local function climb_to_root()
  local input, root = quarto.doc.input_file, quarto.project.directory
  if not input or not root then return nil end
  local dir = pandoc.path.directory(pandoc.path.make_relative(input, root))
  if dir == "." or dir == "" then return nil end
  return "^" .. string.rep("%.%./", #pandoc.path.split(dir))
end

local prefix = climb_to_root()
if not prefix then return {} end

return {
  {
    Link = function(link)
      local rest = link.target:match(prefix .. "(.*)$")
      if rest and not rest:match("^%.%./") then
        link.target = "/" .. rest
        return link
      end
    end,
  },
}
