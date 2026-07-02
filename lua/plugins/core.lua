return {
  {
    "nvim-mini/mini.nvim",
    version = "*",
    config = function()
      require("mini.trailspace").setup()
      require("mini.fuzzy").setup()
      require("mini.indentscope").setup({
        draw = {
          animation = function()
            return 0
          end,
          delay = 0,
        },
        try_as_border = true,
      })
    end,
  },
  {
    "ray-x/go.nvim",
    dependencies = { -- optional packages
      "ray-x/guihua.lua",
      "neovim/nvim-lspconfig",
      "nvim-treesitter/nvim-treesitter",
    },
    config = function()
      require("go").setup()
    end,
    event = { "CmdlineEnter" },
    ft = { "go", "gomod" },
    build = ':lua require("go.install").update_all_sync()', -- if you need to install/update all binaries
  },
  {
    "snacks.nvim",
    opts = {
      indent = { enabled = false },
      words = { enabled = false },
    },
  },
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      highlight = {
        enable = true,
        additional_vim_regex_highlighting = true,
      },
      indent = {
        enable = true,
        disable = { "ruby" },
      },
      ensure_installed = {
        "bash",
        "diff",
        "html",
        "javascript",
        "jsdoc",
        "json",
        "jsonc",
        "lua",
        "hcl",
        "luadoc",
        "luap",
        "go",
        "markdown",
        "markdown_inline",
        "python",
        "query",
        "regex",
        "terraform",
        "toml",
        "ruby",
        "rust",
        "vim",
        "vimdoc",
        "xml",
        "yaml",
      },
    },
  },
}
