return {
  {
    "catgoose/nvim-colorizer.lua",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      -- Only CSS, markup, and JS/TS-family buffers: inline `styles: \`...\``
      -- blocks in Angular components are covered by the typescript files.
      filetypes = {
        "css",
        "scss",
        "sass",
        "less",
        "postcss",
        "html",
        "htmlangular",
        "javascript",
        "javascriptreact",
        "typescript",
        "typescriptreact",
        "vue",
        "svelte",
        "astro",
        -- Named colors are useful in stylesheets but would paint ordinary prose
        -- or identifiers in markup/templates, so keep them off there.
        html = { parsers = { names = { enable = false } } },
        htmlangular = { parsers = { names = { enable = false } } },
        vue = { parsers = { names = { enable = false } } },
        svelte = { parsers = { names = { enable = false } } },
        astro = { parsers = { names = { enable = false } } },
      },
      options = {
        parsers = {
          -- names + hex (3/4/6/8 digit) + rgb/rgba + hsl/hsla + oklch + var()
          -- resolution, including variables defined in the same buffer.
          css = true,
        },
        hooks = {
          -- In JS/TS buffers allow CSS named colors (red, tomato, ...) only
          -- when they look like a CSS declaration value, e.g. `color: red;`
          -- inside an Angular inline `styles` block, not ordinary identifiers.
          should_highlight_color = function(_, parser_name, ctx)
            if parser_name ~= "names" then
              return true
            end
            local ft = vim.bo[ctx.bufnr].filetype
            if
              ft == "typescript"
              or ft == "typescriptreact"
              or ft == "javascript"
              or ft == "javascriptreact"
            then
              local before = ctx.line:sub(1, ctx.col)
              return before:match("^%s*[%w%-]+%s*:%s*[^:;{}]*$") ~= nil
            end
            return true
          end,
        },
        display = {
          -- VS Code-like swatch painted behind the color value. Change to
          -- "virtualtext" if you prefer a small square after the value.
          mode = "background",
          disable_document_color = true,
        },
      },
    },
  },
}
