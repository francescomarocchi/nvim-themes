-- Lualine theme derived from one of this config's theme palettes.

local themes = require("themes.palettes")

local M = {}

local function channel(value)
  value = value / 255
  return value <= 0.03928 and value / 12.92 or ((value + 0.055) / 1.055) ^ 2.4
end

local function luminance(hex)
  local r, g, b = hex:match("^#(%x%x)(%x%x)(%x%x)$")
  return 0.2126 * channel(tonumber(r, 16))
    + 0.7152 * channel(tonumber(g, 16))
    + 0.0722 * channel(tonumber(b, 16))
end

local function contrast(a, b)
  local la, lb = luminance(a), luminance(b)
  if la < lb then
    la, lb = lb, la
  end
  return (la + 0.05) / (lb + 0.05)
end

local function readable(c, bg)
  return contrast(c.fg, bg) >= contrast(c.bg, bg) and c.fg or c.bg
end

--- Build a lualine theme table for the given theme slug.
---@param slug string
function M.get(slug)
  local c = themes[slug]
  if not c then
    error(("Unknown theme %q"):format(tostring(slug)))
  end

  local function mode(bg)
    return {
      a = { fg = readable(c, bg), bg = bg, gui = "bold" },
      b = { fg = c.text, bg = c.surface_alt },
      c = { fg = c.status_fg, bg = c.status_bg },
    }
  end

  return {
    normal = mode(c.accent),
    insert = mode(c.ok),
    visual = mode(c.warning),
    replace = mode(c.error),
    command = mode(c.info),
    terminal = mode(c.syntax.keyword),
    inactive = {
      a = { fg = c.muted, bg = c.surface_alt, gui = "bold" },
      b = { fg = c.muted, bg = c.surface },
      c = { fg = c.muted, bg = c.status_inactive_bg },
    },
  }
end

return M
