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
  --
  --
  {
    "ray-x/go.nvim",
       dependencies = {  -- optional packages
         "ray-x/guihua.lua",
         "neovim/nvim-lspconfig",
         "nvim-treesitter/nvim-treesitter",
       },
      opts = function()
        require("go").setup(opts)
    	local format_sync_grp = vim.api.nvim_create_augroup("GoFormat", {})
    	vim.api.nvim_create_autocmd("BufWritePre", {
        pattern = "*.go",
        callback = function()
           require('go.format').goimports()
        end,
        group = format_sync_grp,
      })
      return {
      -- lsp_keymaps = false,
      -- other options
      }
    end,
    event = {"CmdlineEnter"},
    ft = {"go", 'gomod'},
    build = ':lua require("go.install").update_all_sync()' -- if you need to install/update all binaries
  },
  -- {
  --   'OXY2DEV/markview.nvim',
  --   lazy = false,

  --   -- Completion for `blink.cmp`
  --   -- dependencies = { "saghen/blink.cmp" },
  -- },
}
