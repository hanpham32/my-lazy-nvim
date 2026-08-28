return {
  {
    "nvim-treesitter/nvim-treesitter",
    event = { "BufReadPost", "BufNewFile" },
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed, {
        "lua",
        "python",
        "rust",
        "c",
        "bash",
        "yaml",
        "json",
        "html",
        "css",
        "tsx",
        "typescript",
        "javascript",
        "markdown",
        "markdown_inline",
        "query",
        "regex",
        "linkerscript",
      })
    end,
  },
}
