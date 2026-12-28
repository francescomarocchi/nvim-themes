# Neovim config

A personal [LazyVim](https://github.com/LazyVim/LazyVim) configuration with a
custom collection of 21 colorschemes, matching lualine themes, and a `:Themes`
picker.

## Install on another machine

Requirements: Neovim, Git, and a Nerd Font for the LazyVim UI. This repository
is private, so authenticate with GitHub first (for example through an SSH key
or `gh auth login`).

```sh
git clone git@github.com:francescomarocchi/nvim-themes.git ~/.config/nvim
nvim
```

Lazy.nvim bootstraps itself and installs the plugins on the first launch;
Mason installs language servers and tools on demand. Back up any existing
`~/.config/nvim` before cloning. To update another machine later:

```sh
git -C ~/.config/nvim pull
```

The active default colorscheme is `francula`.

## Editor features

- **Angular inline templates** — the `angular` Treesitter parser is installed
  via `lua/plugins/angular.lua`, and `queries/typescript/injections.scm` extends
  nvim-treesitter's injections so both backtick and short quoted
  `@Component({ template: ... })` templates get Angular/HTML highlighting
  (control flow `@if`/`@for`, bindings, interpolations, tags, attributes).
  The vtsls `textDocument/documentHighlight` handler also drops the spurious
  highlight covering the whole inline template while keeping normal symbol
  references, so editing no longer paints the whole backtick block.
- **Tailwind class sorting** — `lua/config/tailwind_sort.lua` runs on
  `BufWritePre`. It locates class lists with Treesitter
  (`queries/angular/tailwind.scm`, `queries/html/tailwind.scm`) and CSS
  `@apply`, then calls the attached `tailwindcss-language-server` sort request
  (`@/tailwindCSS/sortSelection`, the same engine as VS Code). It covers
  Angular inline and external templates, HTML, and CSS `@apply`; class lists
  containing `{{ }}` / `${}` / EJS-style expressions are left untouched. Run
  `:TailwindSort` to sort the current buffer manually. Requires a Tailwind
  project with the `tailwindcss` LSP attached.
- **CSS color previews** — `catgoose/nvim-colorizer.lua` paints VS Code-style
  swatches behind color values in CSS/SCSS/Sass/Less/PostCSS, HTML, Vue,
  Svelte, Astro, and JS/TS buffers (including Angular inline `styles`). It
  recognizes hex, rgb/rgba, hsl/hsla, oklch, `var()` (resolved against
  same-buffer definitions and `@import`s), and CSS named colors. In JS/TS
  buffers named colors are previewed only on CSS-declaration lines (for example
  `color: red;` inside inline styles), so identifiers such as `red` or strings
  like `"tomato"` are not painted. Toggle the current buffer with
  `:ColorizerToggle`.

## Themes

`francula` is the active default. Run `:Themes` to open the picker,
`:Themes <name>` to switch directly, or use the standard `:colorscheme <name>`.
Every theme has a matching lualine theme with the same name.

Eight themes are original to this config: `francula`, `borland`, `creativity`,
`jamaica`, `jamaica-light`, `vespers`, `sweet-pea`, and `felce`. The other 13
are adapted from Codigrate's free themes and are listed under
[Adapted themes](#adapted-themes).

### Francula

**Francula** (Frank + Darcula) is an original theme for this config, inspired
by JetBrains' Darcula: a comfortable charcoal `#2B2B2B` editor (not pitch
black) with slate panels `#313335` / `#3C3F41`, cool gray-blue text `#A9B7C6`,
and three main code colours:

- **Orange `#E6914C` / `#FFC66D`** — keywords, callables, titles, focus
  borders, Normal mode, and the active line number.
- **Blue `#6FA8DC` / `#7FB4E0`** — types, constants, numbers, booleans, links,
  Visual selection, and info/diff-change accents.
- **Green `#7FB36A` / `#8FBC76`** — strings, properties, attributes, tags,
  search matches, Insert mode, and success/diff-add accents.
- **Supporting tones** — amber `#E5B567` for warnings, rose `#D9777F` /
  `#EF8088` for errors, muted gray-blue `#8A96A3` for comments, and classic
  classic selection blue `#214283` for Visual mode.

Switch with `:Themes francula` or `:colorscheme francula`. The matching lualine
theme is `francula`.

### Borland

A DOS-era Turbo C++ / Turbo Pascal-style interface on solid Borland blue
`#0000AA`, built around a four-colour CGA palette:

- **Borland blue `#0000AA`** — the solid editor, gutter, and panel background.
- **DOS yellow `#FFFF55`** — primary text, variables, active line number, and
  Visual mode. Search highlights and the current match flip to yellow with
  deep blue text.
- **Bright cyan `#55FFFF`** — the third colour: functions, tags, focus borders,
  Visual selection, and Normal mode. Cyan also carries the status bar and the
  active tab with deep blue `#000080` text.
- **White `#FFFFFF`** — the fourth colour: keywords, types, titles, and the
  active bracket, with bold keywords and headings.
- **Supporting DOS-family accents** — gold `#FFD75F` for constants and numbers,
  pale cyan `#A8E8FF` for strings, light blue-gray `#A8C0E8` for comments and
  line numbers, deep navy `#0000B8`/`#0000C8` panels, and red/green for
  diagnostics, diffs, and Insert/Replace modes.

Switch with `:Themes borland` or `:colorscheme borland`. The matching lualine
theme is `borland`.

### Creativity

An energy-and-focus test theme: **solid orange `#FF8C00`** across the editor,
gutter, and panels, with cool ink for contrast.

- **Ink navy `#051A38`** — primary text, keywords, titles, and the active line
  number; the darkest ink for the strongest contrast.
- **Cobalt `#0A3A82`** — functions, constructors, tags, directories, floats,
  and focus borders.
- **Deep teal `#084459`** — methods, properties, links, and selectors, kept
  distinct from the cobalt callables.
- **Violet `#351A78` / plum `#641C5A`** — types and constants, numbers, and
  booleans.
- **Graphite gray `#3B3B3B` / `#423B35`** — comments and strings, plus
  inactive line numbers.
- **Deep blue `#0B2A4D` / `#051A38`** — selection, search, and the status line,
  with warm cream `#FFF3DC` text so highlights stay readable against the
  orange.

It is `kind = "light"` (the whole canvas is bright) even though the ink is
dark. Switch with `:Themes creativity` or `:colorscheme creativity`. The
matching lualine theme is `creativity`.

To leave the orange canvas, switch with `:Themes francula`, `:Themes borland`,
or `:Themes jamaica`, and update `colorscheme` in `lua/config/lazy.lua` to
match.

### Jamaica themes

Two original themes are built from the Jamaican flag's digital colours:
`jamaica` (dark) and `jamaica-light`, each with a bold hibiscus-red fourth
accent so they do not feel flat. The real
Jamaican flag is green, gold, and black; red is a deliberate addition here.

**Jamaica (dark)** uses:

- **Hibiscus red `#FF4D5A`** (lighter `#FF5A66` / `#FF7A85` for callables) —
  floats, directories, incremental search, lualine Normal, functions, methods,
  constructors, and headings.
- **Flag green `#009B3A`** — anchors ANSI green and the tab accent; leaf, mint,
  and emerald greens (`#8BDB8E` strings, `#7FE3B4` variables, `#4ADE80` Insert)
  fill out the code.
- **Flag gold `#FED100`** — keywords, warnings, current search, cursor, the
  active line number, and lualine Visual.
- **Black `#000000`** — the base, developed into green-tinted near-black
  surfaces. Warm cream text, amber numbers, seafoam info/links, and deep
  crimson for errors and Replace mode (`#C92A3A`) complete the palette.

**Jamaica Light** carries the same palette onto warm cream paper (`#FAF7EC`)
with near-black ink. Deep hibiscus `#B3261E` drives chrome, Normal mode,
functions, constructors, and headings; methods use burnt hibiscus `#A33A1E`,
and errors/Replace use deep maroon `#8F1D17`. Greens carry strings (`#0B6F39`),
variables (`#0B6F5A`), types (`#1F5E43`), markup punctuation (`#006B2D`), Insert
mode (`#2DBE68`), git additions, and the dark-green status block (`#0D3A22`).
Flag gold stays exact `#FED100` on fills (Visual, current search, bracket match)
and becomes `#7A5D00` ochre for keywords and the active line number. Info and
links stay seafoam `#0F766E`.

Switch with `:Themes jamaica` or `:Themes jamaica-light` (or `:colorscheme`).
The matching lualine themes are `jamaica` and `jamaica-light`.

### Vespers

**Vespers** is the twilight office in an illuminated manuscript: a mid-tone
theme, neither the glare of day nor the dark of night. Its ground `#CBB9A0` is
aged ivory stone with relative luminance `0.499` — halfway between black and
white — read with espresso-brown ink. The loader marks it `kind = "light"`
because the ground is ivory rather than umber.

- **Ivory `#CBB9A0` / `#DFD0B8`** — the vellum ground, raised panels, and
  floating windows, with warm ink `#211510` / `#2F2019` for variables,
  operators, punctuation, and body text.
- **Crimson `#7D1823`** — the rubrics: keywords, headings, tags, preprocessor
  directives, variable specials, floats, directories, incremental search, and
  lualine Normal. Errors and Replace use the deeper wine `#6B1420`.
- **Old gold `#D8B860` / `#5C3F0C`** — gold-leaf fills for Visual, current
  search, and matched brackets (always with dark ink); dark-gold ochre text for
  functions, methods, constructors, attributes, decorators, escapes, and
  regexes. Numbers, booleans, constants, and enums use burnt umber/sienna
  `#69321F`.
- **Brown `#5A3A25` / `#52321F`** — strings, properties, and parameters in
  leather and deep brown; comments use sepia `#574334` italic.
- **Deep walnut `#4F1822`** — the status block with ivory `#F8EDD9` text;
  pale ivory panels `#D2C0A6` / `#D9C8AE`; selected menu rows `#E7D6BA`.
- **Supporting jewel tones** — a restrained stained-glass slate blue `#2F4860`
  for info, links, and Command mode; antique olive `#364524` for success, git
  additions, and Insert mode.

Lualine reads like the office: crimson Normal, olive Insert, bright gold Visual,
wine Replace, slate-blue Command, crimson Terminal. Switch with
`:Themes vespers` or `:colorscheme vespers`; the matching lualine theme is
`vespers`.

### Sweet Pea

**Sweet Pea** is a bedtime-storybook nature theme: a dusky pea-green ground,
butter-yellow ink, strawberry-red accents, cocoa browns, and clean-sky azure.
The ground is a muted twilight pea `#42593A` rather than bright lime, so the
pastels stay soft yet readable; the engine marks it `kind = "dark"`.

- **Pea green `#42593A`** — editor and night-meadow ground; deeper moss panels
  `#3C5236` / `#364B31`, floats `#354A30`, soft sage borders `#6F8A68`.
  Visual and selected rows sink to deep leaf `#2F432C` / `#33482E`.
- **Butter yellow `#FFF3BE` / `#FFE9A3`** — body text, variables, cursor,
  active line number, active tab (`#FFE9A3`), current search, and lualine
  Visual. Functions, methods, constructors, and emphasis use pale buttercream
  `#FFF7D6`.
- **Strawberry red `#FFB8B0`** — keywords, headings, tags, preprocessor
  directives, floats, directories, incremental search, and lualine Normal;
  deeper berry `#8F3F4B` carries Replace and errors (diagnostic ink `#FFC0B8`).
- **Cocoa, rose, and apricot** — strings `#E8C6A6`, properties `#EAC0A2`,
  parameters `#EAC1A6`, comments `#E6C3B2` italic, numbers/booleans/constants
  `#FFD8A0`, attributes `#FFD8A8`, and a warm berry-brown status block
  `#4E3034` with buttercream `#FFF6DC` text.
- **Clean-sky azure `#A8D8EA` / `#98D5E8`** — types, links, info, matched
  brackets (azure fill with deep `#263A30` text), and Command mode. Search
  uses a deeper twilight azure `#315565` with cream text.
- **Pistachio mint `#B8E0B4` / deep pine `#344C3A`** — success, git additions,
  diff-add, and Insert mode.

Lualine goes strawberry Normal, pistachio Insert, butter-yellow Visual, berry
Replace, sky-blue Command, strawberry Terminal. Switch with `:Themes sweet-pea`
or `:colorscheme sweet-pea`; the matching lualine theme is `sweet-pea`.

### Felce

**Felce** (Italian for "fern") is a moonlit fernery made entirely of green
tones. Its ground `#3B5034` is Sweet Pea's `#42593A` darkened by about 10% in
RGB, and every colour is green-dominant with hues between roughly 74° and 166°
— no red, yellow, azure, or brown.

- **Pea/fern ground `#3B5034`** — editor; deeper moss panels `#354A30` /
  `#30432B`, floats `#2F422A`, sage borders `#64845F`; Visual and selected
  rows sink to deep leaf `#2C4028`.
- **Pale fern ink `#DDF2CC` / `#D3EBC3`** — body text, variables, line numbers;
  functions, methods, constructors, and emphasis use paler fern-cream
  `#E6F6D8`; operators are `#C4DDB9` and punctuation `#A8C6A2`.
- **Mint-fern `#BDE8A8` / `#C8EFB4`** — keywords, headings, tags, preprocessor
  directives, floats, directories, incremental search, menu matches, and
  lualine Normal; deeper pine `#263D2E` carries Replace and errors (diagnostic
  ink `#E8F8D0`).
- **Lime new growth `#CDE8A0` / `#CDE69E`** — numbers, booleans, constants,
  enums, cursor, active line number, active tab, current search, and lualine
  Visual; escapes, regexes, decorators, and attributes use nearby green-lime
  tints `#C8E6A0` / `#C8E6A6`.
- **Sage and moss `#ACCFA1` / `#B2D2A6` / `#9FC496`** — strings and literals
  `#ACCFA1`, properties `#B2D2A6`, parameters `#9FC496`; comments use soft sage
  `#A6C4A2` italic and doc comments `#B4CEAE`.
- **Celadon `#9AD8BE`** — types, links, info, matched brackets (celadon fill
  with deep `#223423` text), and Command mode. Search uses deep teal-green
  `#2C4A3F` with pale fern text `#DDF2CC`.
- **Deep pine and pale pistachio** — status block `#263A2B` with `#DDF2CC`
  text, success `#BDE8A8` on `#2F4830`; Insert mode uses pale pistachio
  `#D8F0C2`.

Lualine goes mint Normal, pale-pistachio Insert, lime Visual, deep-pine Replace,
celadon Command, mint Terminal. Switch with `:Themes felce` or
`:colorscheme felce`; the matching lualine theme is `felce`.

### Adapted themes

Thirteen palettes are adapted from the free Codigrate themes (Zed and VS Code
releases) under the MIT license in `lua/themes/LICENSE-codigrate`. They use
plain colorscheme names and matching lualine themes:

`aurora-borealis`, `autumn`, `everest`, `roraima`, `sakura`, `sequoia`,
`istanbul`, `miami`, `paris`, `rio-de-janeiro`, `rio-de-janeiro-dark`,
`tallinn`, and `tokyo`.

### Credits and license

The custom theme loader and the eight original themes (`francula`, `borland`,
`creativity`, `jamaica`, `jamaica-light`, `vespers`, `sweet-pea`, `felce`) are
maintained in this config. The 13 adapted palettes are from Codigrate's free
themes under the MIT license in `lua/themes/LICENSE-codigrate`. The LazyVim
starter license is in `LICENSE`.

Pre-theme snapshots of this config live in `~/.local/share/nvim/snapshots/`
(for example `nvim-config-before-jamaica-20261228-101657.tar.gz`,
`nvim-config-before-vespers-20261228-114143.tar.gz`,
`nvim-config-before-sweet-pea-20261228-124607.tar.gz`, and
`nvim-config-before-felce-20261228-141426.tar.gz`).
