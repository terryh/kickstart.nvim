-- You can add your own plugins here or in other files in this directory!
--  I promise not to create any merge conflicts in this directory :)
--
-- See the kickstart.nvim README for more information
return {
  -- {
  --   'catppuccin/nvim',
  --   name = 'catppuccin',
  --   priority = 1000,
  --   config = function()
  --     vim.cmd.colorscheme 'catppuccin'
  --   end,
  -- },
  -- telescope could just travel buffer
  -- {
  --   'akinsho/bufferline.nvim',
  --   version = '*',
  --   dependencies = 'nvim-tree/nvim-web-devicons',
  --   config = function()
  --     require('bufferline').setup {}
  --   end,
  -- },
  {
    'github/copilot.vim',
    name = 'copilot',
    priority = 1000,
  },
  -- {
  --   'olexsmir/gopher.nvim',
  --   ft = 'go', -- Load only for Go filetypes
  --   config = function()
  --     require('gopher').setup() -- Initialize gopher.nvim
  --   end,
  --   requires = {
  --     'nvim-treesitter/nvim-treesitter', -- gopher.nvim might depend on treesitter for syntax highlighting
  --     -- Other dependencies if specified by gopher.nvim
  --   },
  -- },
  {
    "fatih/vim-go",
    ft = "go", -- Optional: load the plugin only for Go file types
    build = ":GoInstallBinaries", -- Optional: run this command after installation
    config = function()
    -- Your specific vim-go configuration options can go here (Lua or Vimscript)
    vim.g.go_fmt_command = "gofmt" -- Example setting
    end,
  },
  -- {
  --   'OXY2DEV/markview.nvim',
  --   lazy = false,

  --   -- Completion for `blink.cmp`
  --   -- dependencies = { "saghen/blink.cmp" },
  -- },
}
