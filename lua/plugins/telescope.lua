return {
  "nvim-telescope/telescope.nvim",
  version = "*",
  dependencies = {
    "nvim-lua/plenary.nvim",
    { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
  },
  keys = {
    -- disable the keymap to grep files
    { "<leader>/", false },
    {
      "<leader>ff",
      function()
        require("telescope.builtin").find_files({
          -- hidden = true,
          -- no_ignore = true,
        })
      end,
      desc = "Find files, respects .gitignore",
    },
    -- add a keymap to browse plugin files
    {
      "<leader>fp",
      function()
        require("telescope.builtin").find_files({ cwd = require("lazy.core.config").options.root })
      end,
      desc = "Find Plugin File",
    },
    {
      "<leader>fa",
      function()
        require("telescope.builtin").live_grep()
      end,
      desc = "Grep files",
    },
    {
      "<leader>fg",
      function()
        require("telescope.builtin").live_grep({
          attach_mappings = function(prompt_bufnr, map)
            local actions = require("telescope.actions")
            map("i", "<CR>", actions.send_to_qflist + actions.open_qflist)
            map("n", "<CR>", actions.send_to_qflist + actions.open_qflist)
            return true
          end,
        })
      end,
      desc = "Grep files → quickfix",
    },
    {
      "<leader>fs",
      function()
        require("telescope.builtin").lsp_document_symbols({
          symbols = { "Function", "Method" },
        })
      end,
      desc = "Find functions in buffer",
    },
  },
}
