-- Quarto resolves "/x" against the project root and writes it back relative
-- to the document ("../../../../x"). On the site "/" is the site root, so a
-- link that climbs exactly to the project root becomes "/x" again.

local function climb_to_root()
  local input, root = quarto.doc.input_file, quarto.project.directory
  if not input or not root then return nil end
  local dir = pandoc.path.directory(pandoc.path.make_relative(input, root))
  if dir == "." or dir == "" then return nil end
  return string.rep("../", #pandoc.path.split(dir))
end

local climb = climb_to_root()
if not climb then return {} end
local prefix = "^" .. climb:gsub("%.", "%%.")

return {
  {
    Link = function(link)
      if link.target == climb:sub(1, -2) then
        link.target = "/"
        return link
      end
      local rest = link.target:match(prefix .. "(.*)$")
      if rest and not rest:match("^%.%./") then
        link.target = "/" .. rest
        return link
      end
    end,
  },
}
