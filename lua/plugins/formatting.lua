return {
  {
    "stevearc/conform.nvim",
    opts = {
      formatters = {
        -- Custom formatter for json/jsonc that uses the jsonls LSP via
        -- vim.lsp.buf.format. This avoids the race where conform runs before
        -- the LSP is attached and warns "no formatter available".
        jsonls = {
          format = function(self, ctx, lines, callback)
            local clients = vim.lsp.get_clients({ bufnr = ctx.buf, name = "jsonls" })
            if #clients == 0 then
              callback(nil, lines)
              return
            end
            local original = vim.api.nvim_buf_get_lines(ctx.buf, 0, -1, false)
            vim.lsp.buf.format({ bufnr = ctx.buf, name = "jsonls", async = false })
            local formatted = vim.api.nvim_buf_get_lines(ctx.buf, 0, -1, false)
            vim.api.nvim_buf_set_lines(ctx.buf, 0, -1, false, original)
            callback(nil, formatted)
          end,
        },
      },
      formatters_by_ft = {
        javascript = { "prettier" },
        typescript = { "prettier" },
        javascriptreact = { "prettier" },
        typescriptreact = { "prettier" },
        vue = { "prettier" },
        css = { "prettier" },
        scss = { "prettier" },
        less = { "prettier" },
        html = { "prettier" },
        yaml = { "prettier" },
        markdown = { "prettier" },
        ["markdown.mdx"] = { "prettier" },
        graphql = { "prettier" },
        handlebars = { "prettier" },
        rust = { "rustfmt" },
        lua = { "stylua" },
        python = { "black" },
        toml = { "taplo" },
        gdscript = { "gdscript-formatter" },
        json = { "jsonls" },
        jsonc = { "jsonls" },
      },

      default_format_opts = {
        timeout_ms = 2000,
        async = false,
        quiet = false,
        lsp_format = "never",
        -- must be false so the go formatter chain (goimports -> gofumpt)
        -- from the lang.go extra runs in full
        stop_after_first = false,
      },
    },
  },
}
