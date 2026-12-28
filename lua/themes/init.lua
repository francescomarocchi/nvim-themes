-- Theme loader for this Neovim config.
-- "Jamaica", "Jamaica Light", "Creativity", "Borland", "Francula", "Vespers",
-- "Sweet Pea", and "Felce" are hand-built themes for this config. The remaining
-- 13 palettes are adapted from Codigrate's free themes; see LICENSE-codigrate.

local themes = require("themes.palettes")

local M = {}

local ORDER = {
  "francula",
  "borland",
  "creativity",
  "jamaica",
  "jamaica-light",
  "vespers",
  "sweet-pea",
  "felce",
  "aurora-borealis",
  "autumn",
  "everest",
  "roraima",
  "sakura",
  "sequoia",
  "istanbul",
  "miami",
  "paris",
  "rio-de-janeiro",
  "rio-de-janeiro-dark",
  "tallinn",
  "tokyo",
}

local function set(groups)
  for name, spec in pairs(groups) do
    vim.api.nvim_set_hl(0, name, spec)
  end
end

--- Return metadata for all available themes.
---@return { slug: string, name: string, kind: string, collection: string }[]
function M.list()
  local items = {}
  for _, slug in ipairs(ORDER) do
    local c = themes[slug]
    items[#items + 1] = {
      slug = slug,
      name = c.name,
      kind = c.kind,
      collection = c.collection,
    }
  end
  return items
end

---@param slug string
---@return table?
function M.get(slug)
  return themes[slug]
end

--- Load a theme by slug.
---@param slug string
function M.load(slug)
  local c = themes[slug]
  if not c then
    error(("Unknown theme %q."):format(tostring(slug)))
  end

  if vim.g.colors_name then
    vim.cmd("hi clear")
  end
  if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
  end

  vim.o.background = c.kind
  vim.o.termguicolors = true
  vim.g.colors_name = slug

  -- Terminal colors (ANSI palette from the theme)
  local term = c.terminal
  vim.g.terminal_color_0 = term.black
  vim.g.terminal_color_1 = term.red
  vim.g.terminal_color_2 = term.green
  vim.g.terminal_color_3 = term.yellow
  vim.g.terminal_color_4 = term.blue
  vim.g.terminal_color_5 = term.magenta
  vim.g.terminal_color_6 = term.cyan
  vim.g.terminal_color_7 = term.white
  vim.g.terminal_color_8 = term.bright_black
  vim.g.terminal_color_9 = term.bright_red
  vim.g.terminal_color_10 = term.bright_green
  vim.g.terminal_color_11 = term.bright_yellow
  vim.g.terminal_color_12 = term.bright_blue
  vim.g.terminal_color_13 = term.bright_magenta
  vim.g.terminal_color_14 = term.bright_cyan
  vim.g.terminal_color_15 = term.bright_white

  local S = c.syntax
  local styles = c.syntax_style or {}

  local comment = { fg = S.comment }
  if styles.comment == "italic" then
    comment.italic = true
  end
  local comment_doc = { fg = S.comment_doc or S.comment }
  if (styles.comment_doc or styles.comment) == "italic" then
    comment_doc.italic = true
  end

  -- Editor & window chrome ---------------------------------------------------
  set({
    Normal = { fg = c.fg, bg = c.bg },
    NormalNC = { fg = c.fg, bg = c.bg },
    NormalFloat = { fg = c.fg, bg = c.float_bg },
    NormalSB = { fg = c.text, bg = c.surface },
    FloatBorder = { fg = c.accent, bg = c.float_bg },
    FloatTitle = { fg = c.accent, bg = c.float_bg, bold = true },
    FloatFooter = { fg = c.muted, bg = c.float_bg },
    EndOfBuffer = { fg = c.invisible },
    NonText = { fg = c.invisible },
    SpecialKey = { fg = c.invisible },
    Whitespace = { fg = c.invisible },
    Conceal = { fg = c.muted },
    Cursor = { fg = c.bg, bg = c.cursor },
    lCursor = { fg = c.bg, bg = c.cursor },
    CursorIM = { fg = c.bg, bg = c.cursor },
    TermCursor = { fg = c.bg, bg = c.cursor },
    TermCursorNC = { fg = c.bg, bg = c.muted },
    CursorLine = { bg = c.line },
    CursorColumn = { bg = c.line },
    ColorColumn = { bg = c.line },
    LineNr = { fg = c.line_number, bg = c.gutter },
    LineNrAbove = { fg = c.line_number, bg = c.gutter },
    LineNrBelow = { fg = c.line_number, bg = c.gutter },
    CursorLineNr = { fg = c.line_number_active, bg = c.gutter, bold = true },
    SignColumn = { fg = c.muted, bg = c.gutter },
    SignColumnSB = { fg = c.muted, bg = c.gutter },
    FoldColumn = { fg = c.muted, bg = c.gutter },
    Folded = { fg = c.folded_fg or c.muted, bg = c.selected },
    CursorLineSign = { bg = c.gutter },
    CursorLineFold = { bg = c.gutter },
    WinSeparator = { fg = c.border },
    VertSplit = { fg = c.border },
    WinBar = { fg = c.fg, bg = c.bg, bold = true },
    WinBarNC = { fg = c.muted, bg = c.bg },
    StatusLine = { fg = c.status_fg, bg = c.status_bg },
    StatusLineNC = { fg = c.muted, bg = c.surface },
    StatusLineTerm = { fg = c.status_fg, bg = c.status_bg, bold = true },
    StatusLineTermNC = { fg = c.muted, bg = c.surface },
    TabLine = { fg = c.tab_fg_inactive, bg = c.tab_inactive_bg },
    TabLineSel = { fg = c.tab_fg_active, bg = c.tab_active_bg, bold = true },
    TabLineFill = { fg = c.muted, bg = c.tabline_bg },
    ToolbarButton = { fg = c.fg, bg = c.selected, bold = true },
    ToolbarLine = { fg = c.fg, bg = c.surface_alt },
  })

  -- Popups & completion menus ------------------------------------------------
  set({
    Pmenu = { fg = c.text, bg = c.surface },
    PmenuSel = { fg = c.fg, bg = c.selected, bold = true },
    PmenuKind = { fg = c.accent_ink, bg = c.surface },
    PmenuKindSel = { fg = c.text, bg = c.selected },
    PmenuExtra = { fg = c.muted, bg = c.surface },
    PmenuExtraSel = { fg = c.text, bg = c.selected },
    PmenuMatch = { fg = c.accent_ink, bg = c.surface, bold = true, underline = true },
    PmenuMatchSel = { fg = c.fg, bg = c.selected, bold = true, underline = true },
    PmenuSbar = { bg = c.surface_alt },
    PmenuThumb = { bg = c.muted },
    WildMenu = { fg = c.fg, bg = c.selected, bold = true },
    ComplHint = { fg = c.muted },
    ComplHintMore = { fg = c.muted },
    ComplMatchIns = { fg = c.fg },
  })

  -- Search, selection, messages ---------------------------------------------
  set({
    Visual = { fg = c.on_selection, bg = c.selection },
    VisualNOS = { bg = c.selected },
    Search = { fg = c.on_search, bg = c.search_bg },
    IncSearch = { fg = c.on_accent, bg = c.accent, bold = true },
    CurSearch = { fg = c.on_warning, bg = c.warning, bold = true },
    Substitute = { fg = c.on_warning, bg = c.warning, bold = true },
    MatchParen = { fg = c.on_bracket, bg = c.bracket_bg, bold = true },
    QuickFixLine = { bg = c.selected },
    Directory = { fg = c.accent },
    Title = { fg = S.title, bold = true },
    MsgArea = { fg = c.fg, bg = c.bg },
    MsgSeparator = { fg = c.border, bg = c.bg },
    ModeMsg = { fg = c.fg, bold = true },
    MoreMsg = { fg = c.ok_ink },
    Question = { fg = c.info_ink },
    ErrorMsg = { fg = c.error_ink, bold = true },
    WarningMsg = { fg = c.warning_ink },
    Error = { fg = c.error_ink, bold = true },
    Todo = { fg = c.warning_ink, bg = c.warning_bg, bold = true },
  })

  -- Spelling -----------------------------------------------------------------
  set({
    SpellBad = { sp = c.error, undercurl = true },
    SpellCap = { sp = c.info, undercurl = true },
    SpellLocal = { sp = c.warning, undercurl = true },
    SpellRare = { sp = c.accent, undercurl = true },
  })

  -- Diff & version control ---------------------------------------------------
  set({
    DiffAdd = { fg = c.fg, bg = c.diff_add_bg },
    DiffChange = { fg = c.fg, bg = c.diff_change_bg },
    DiffDelete = { fg = c.fg, bg = c.diff_delete_bg },
    DiffText = { fg = c.fg, bg = c.diff_change_text, bold = true },
    diffAdded = { fg = c.added_ink },
    diffRemoved = { fg = c.deleted_ink },
    diffChanged = { fg = c.changed_ink },
    diffFile = { fg = c.info_ink, bold = true },
    diffNewFile = { fg = c.added_ink, bold = true },
    diffOldFile = { fg = c.deleted_ink, bold = true },
    diffLine = { fg = c.muted },
    diffIndexLine = { fg = c.accent_ink },
    diffSubname = { fg = S["function"] },
    Added = { fg = c.added_ink },
    Changed = { fg = c.changed_ink },
    Removed = { fg = c.deleted_ink },
  })

  local git_signs = {
    { "Add", c.added_ink },
    { "Change", c.changed_ink },
    { "Delete", c.deleted_ink },
    { "Topdelete", c.deleted_ink },
    { "Changedelete", c.changed_ink },
    { "Untracked", c.hint_ink },
  }
  for _, sign in ipairs(git_signs) do
    local suffix, color = sign[1], sign[2]
    set({
      ["GitSigns" .. suffix] = { fg = color, bg = c.gutter },
      ["GitSigns" .. suffix .. "Nr"] = { fg = color, bg = c.gutter },
      ["GitGutter" .. suffix] = { fg = color, bg = c.gutter },
    })
  end
  set({
    GitSignsAddLn = { bg = c.diff_add_bg },
    GitSignsChangeLn = { bg = c.diff_change_bg },
    GitSignsDeleteLn = { bg = c.diff_delete_bg },
    GitSignsAddInline = { bg = c.diff_add_text },
    GitSignsChangeInline = { bg = c.diff_change_text },
    GitSignsDeleteInline = { bg = c.diff_delete_text },
    GitSignsAddPreview = { fg = c.added_ink, bg = c.diff_add_bg },
    GitSignsDeletePreview = { fg = c.deleted_ink, bg = c.diff_delete_bg },
    GitSignsCurrentLineBlame = { fg = c.muted, italic = true },
  })

  -- Diagnostics & LSP --------------------------------------------------------
  local diagnostics = {
    { "Error", c.error, c.error_bg, c.error_ink },
    { "Warn", c.warning, c.warning_bg, c.warning_ink },
    { "Info", c.info, c.info_bg, c.info_ink },
    { "Hint", c.hint, c.hint_bg, c.hint_ink },
    { "Ok", c.ok, c.ok_bg, c.ok_ink },
  }
  for _, diag in ipairs(diagnostics) do
    local level, color, soft_bg, ink = diag[1], diag[2], diag[3], diag[4]
    set({
      ["Diagnostic" .. level] = { fg = ink },
      ["DiagnosticSign" .. level] = { fg = ink, bg = c.gutter },
      ["DiagnosticVirtualText" .. level] = { fg = ink, bg = soft_bg },
      ["DiagnosticFloating" .. level] = { fg = ink, bg = c.float_bg },
      ["DiagnosticUnderline" .. level] = { sp = color, undercurl = true },
    })
  end
  set({
    DiagnosticDeprecated = { fg = c.muted, strikethrough = true },
    DiagnosticUnnecessary = { fg = c.muted },
    DiagnosticVirtualTextUnnecessary = { fg = c.muted },
    LspReferenceText = { bg = c.word_read_bg },
    LspReferenceRead = { bg = c.word_read_bg },
    LspReferenceWrite = { bg = c.word_write_bg },
    LspReferenceTarget = { bg = c.word_read_bg },
    LspInlayHint = { fg = c.muted, bg = c.gutter, italic = true },
    LspCodeLens = { fg = c.muted, italic = true },
    LspCodeLensSeparator = { fg = c.border },
    LspSignatureActiveParameter = { fg = c.fg, bg = c.selected, bold = true },
    LspInfoBorder = { fg = c.accent, bg = c.float_bg },
    LspInfoTitle = { fg = c.accent, bg = c.float_bg, bold = true },
    LspInfoList = { fg = c.fg, bg = c.float_bg },
    LspInfoFiletype = { fg = c.fg, bg = c.float_bg },
    LspInfoTip = { fg = c.muted, bg = c.float_bg },
  })

  -- Vim legacy syntax groups ------------------------------------------------
  set({
    Comment = comment,
    Constant = { fg = S.constant },
    String = { fg = S.string },
    Character = { fg = S.string },
    Number = { fg = S.number },
    Boolean = { fg = S.boolean },
    Float = { fg = S.number },
    Identifier = { fg = S.variable },
    Function = { fg = S["function"] },
    Statement = { fg = S.keyword, bold = true },
    Conditional = { fg = S.keyword, bold = true },
    Repeat = { fg = S.keyword, bold = true },
    Label = { fg = S.label },
    Operator = { fg = S.operator },
    Keyword = { fg = S.keyword, bold = true },
    Exception = { fg = S.keyword, bold = true },
    PreProc = { fg = S.preproc },
    Include = { fg = S.preproc },
    Define = { fg = S.preproc },
    Macro = { fg = S.preproc },
    PreCondit = { fg = S.preproc },
    Type = { fg = S.type },
    StorageClass = { fg = S.keyword, bold = true },
    Structure = { fg = S.type },
    Typedef = { fg = S.type },
    Special = { fg = S.string_special },
    SpecialChar = { fg = S.string_escape },
    Tag = { fg = S.tag },
    Delimiter = { fg = S.punctuation_delimiter },
    SpecialComment = comment_doc,
    Debug = { fg = S.decorator },
    Underlined = { fg = S.link, underline = true },
    Ignore = { fg = c.muted },
  })

  -- Treesitter ---------------------------------------------------------------
  local keyword = { fg = S.keyword, bold = true }
  local preproc_bold = { fg = S.preproc, bold = true }
  local function keyword_colored(color)
    return { fg = color, bold = true }
  end

  local ts = {
    -- Variables / constants
    ["@variable"] = { fg = S.variable },
    ["@variable.builtin"] = { fg = S.variable_special },
    ["@variable.parameter"] = { fg = S.parameter },
    ["@variable.parameter.builtin"] = { fg = S.parameter },
    ["@variable.member"] = { fg = S.property },
    ["@property"] = { fg = S.property },
    ["@field"] = { fg = S.property },
    ["@constant"] = { fg = S.constant },
    ["@constant.builtin"] = { fg = S.constant },
    ["@constant.macro"] = { fg = S.preproc },
    ["@module"] = { fg = S.namespace },
    ["@module.builtin"] = { fg = S.namespace },
    ["@namespace"] = { fg = S.namespace },
    ["@label"] = { fg = S.label },

    -- Literals
    ["@string"] = { fg = S.string },
    ["@string.documentation"] = comment_doc,
    ["@string.regexp"] = { fg = S.string_regex },
    ["@string.escape"] = { fg = S.string_escape },
    ["@string.special"] = { fg = S.string_special },
    ["@string.special.symbol"] = { fg = S.string_special },
    ["@string.special.path"] = { fg = S.string_special },
    ["@string.special.url"] = { fg = S.link, underline = true },
    ["@string.special.key"] = { fg = S.property },
    ["@character"] = { fg = S.string },
    ["@character.special"] = { fg = S.string_escape },
    ["@boolean"] = { fg = S.boolean },
    ["@number"] = { fg = S.number },
    ["@number.float"] = { fg = S.number },

    -- Functions / constructors
    ["@function"] = { fg = S["function"] },
    ["@function.builtin"] = { fg = S["function"] },
    ["@function.call"] = { fg = S["function"] },
    ["@function.macro"] = { fg = S.preproc },
    ["@function.method"] = { fg = S.method },
    ["@function.method.call"] = { fg = S.method },
    ["@method"] = { fg = S.method },
    ["@constructor"] = { fg = S.constructor },

    -- Keywords & operators
    ["@operator"] = { fg = S.operator },
    ["@keyword"] = keyword,
    ["@keyword.coroutine"] = keyword,
    ["@keyword.function"] = keyword,
    ["@keyword.operator"] = { fg = S.operator },
    ["@keyword.import"] = keyword,
    ["@keyword.type"] = { fg = S.type_builtin, bold = true },
    ["@keyword.modifier"] = keyword,
    ["@keyword.repeat"] = keyword,
    ["@keyword.return"] = keyword,
    ["@keyword.debug"] = keyword,
    ["@keyword.exception"] = keyword,
    ["@keyword.conditional"] = keyword,
    ["@keyword.conditional.ternary"] = { fg = S.operator },
    ["@keyword.directive"] = preproc_bold,
    ["@keyword.directive.define"] = preproc_bold,

    -- Types & attributes
    ["@type"] = { fg = S.type },
    ["@type.builtin"] = { fg = S.type_builtin, bold = true },
    ["@type.definition"] = { fg = S.type },
    ["@type.qualifier"] = keyword,
    ["@attribute"] = { fg = S.decorator },
    ["@attribute.builtin"] = { fg = S.decorator },

    -- Punctuation & tags
    ["@punctuation.delimiter"] = { fg = S.punctuation_delimiter },
    ["@punctuation.bracket"] = { fg = S.punctuation_bracket },
    ["@punctuation.special"] = { fg = S.punctuation_special },
    ["@tag"] = { fg = S.tag },
    ["@tag.builtin"] = { fg = S.tag },
    ["@tag.attribute"] = { fg = S.attribute },
    ["@tag.delimiter"] = { fg = S.tag },

    -- Comments
    ["@comment"] = comment,
    ["@comment.documentation"] = comment_doc,
    ["@comment.error"] = keyword_colored(c.error_ink),
    ["@comment.warning"] = keyword_colored(c.warning_ink),
    ["@comment.todo"] = keyword_colored(c.info_ink),
    ["@comment.note"] = keyword_colored(c.hint_ink),

    -- Diff
    ["@diff.plus"] = { fg = S.diff_plus },
    ["@diff.minus"] = { fg = S.diff_minus },
    ["@diff.delta"] = { fg = c.changed_ink },

    -- Markup
    ["@markup.strong"] = { fg = S.emphasis_strong, bold = true },
    ["@markup.italic"] = { fg = S.emphasis, italic = true },
    ["@markup.strikethrough"] = { fg = S.emphasis, strikethrough = true },
    ["@markup.underline"] = { fg = S.emphasis, underline = true },
    ["@markup.emphasis"] = { fg = S.emphasis, italic = true },
    ["@markup.heading"] = { fg = S.title, bold = true },
    ["@markup.heading.1"] = { fg = S.title, bold = true },
    ["@markup.heading.2"] = { fg = S.title, bold = true },
    ["@markup.heading.3"] = { fg = S.title, bold = true },
    ["@markup.heading.4"] = { fg = S.title, bold = true },
    ["@markup.heading.5"] = { fg = S.title, bold = true },
    ["@markup.heading.6"] = { fg = S.title, bold = true },
    ["@markup.heading.1.delimiter"] = { fg = S.punctuation_markup },
    ["@markup.heading.2.delimiter"] = { fg = S.punctuation_markup },
    ["@markup.heading.3.delimiter"] = { fg = S.punctuation_markup },
    ["@markup.heading.4.delimiter"] = { fg = S.punctuation_markup },
    ["@markup.heading.5.delimiter"] = { fg = S.punctuation_markup },
    ["@markup.heading.6.delimiter"] = { fg = S.punctuation_markup },
    ["@markup.quote"] = { fg = S.comment, italic = true },
    ["@markup.math"] = { fg = S.number },
    ["@markup.link"] = { fg = S.link },
    ["@markup.link.label"] = { fg = S.link },
    ["@markup.link.url"] = { fg = S.link_uri, underline = true },
    ["@markup.raw"] = { fg = S.text_literal },
    ["@markup.raw.block"] = { fg = S.text_literal },
    ["@markup.list"] = { fg = S.punctuation_list },
    ["@markup.list.checked"] = { fg = c.ok_ink },
    ["@markup.list.unchecked"] = { fg = S.punctuation_list },
    ["@markup.environment"] = { fg = S.tag },
    ["@markup.environment.name"] = { fg = S.type },

    -- Misc
    ["@conceal"] = { fg = c.muted },
    ["@error"] = { fg = c.error_ink, bold = true },
    ["@none"] = {},

    -- Legacy treesitter captures still found in some queries/plugins
    ["@parameter"] = { fg = S.parameter },
    ["@include"] = { fg = S.preproc },
    ["@define"] = { fg = S.preproc },
    ["@preproc"] = { fg = S.preproc },
    ["@macro"] = { fg = S.preproc },
    ["@storageclass"] = keyword,
    ["@conditional"] = keyword,
    ["@repeat"] = keyword,
    ["@exception"] = keyword,
    ["@text.literal"] = { fg = S.text_literal },
    ["@text.reference"] = { fg = S.link },
    ["@text.title"] = { fg = S.title, bold = true },
    ["@text.uri"] = { fg = S.link_uri, underline = true },
    ["@text.underline"] = { underline = true },
    ["@text.todo"] = { fg = c.warning_ink, bold = true },
    ["@text.note"] = { fg = c.info_ink },
    ["@text.warning"] = { fg = c.warning_ink },
    ["@text.danger"] = { fg = c.error_ink, bold = true },
  }
  set(ts)
end

return M
