# Neovim config

A personal [LazyVim](https://github.com/LazyVim/LazyVim) configuration with a
custom collection of 18 colorschemes, matching lualine themes, and a `:Themes`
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

## Themes

`francula` is the active default. Run `:Themes` to open the picker,
`:Themes <name>` to switch directly, or use the standard `:colorscheme <name>`.
Every theme has a matching lualine theme with the same name.

Five themes are original to this config: `francula`, `borland`, `creativity`,
`jamaica`, and `jamaica-light`. The other 13 are adapted from Codigrate's free
themes and are listed under [Adapted themes](#adapted-themes).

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

### Adapted themes

Thirteen palettes are adapted from the free Codigrate themes (Zed and VS Code
releases) under the MIT license in `lua/themes/LICENSE-codigrate`. They use
plain colorscheme names and matching lualine themes:

`aurora-borealis`, `autumn`, `everest`, `roraima`, `sakura`, `sequoia`,
`istanbul`, `miami`, `paris`, `rio-de-janeiro`, `rio-de-janeiro-dark`,
`tallinn`, and `tokyo`.

### Credits and license

The custom theme loader and the five original themes (`francula`, `borland`,
`creativity`, `jamaica`, `jamaica-light`) are maintained in this config. The
13 adapted palettes are from Codigrate's free themes under the MIT license in
`lua/themes/LICENSE-codigrate`. The LazyVim starter license is in `LICENSE`.

Pre-theme snapshots of this config live in `~/.local/share/nvim/snapshots/`
(for example `nvim-config-before-jamaica-20261228-101657.tar.gz`).
