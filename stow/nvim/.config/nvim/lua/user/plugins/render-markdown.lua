return {
  -- https://github.com/meanderingprogrammer/render-markdown.nvim
  'meanderingprogrammer/render-markdown.nvim',
  dependencies = {
    'nvim-treesitter/nvim-treesitter',
    'nvim-mini/mini.nvim',
  },
  ft = { 'markdown' },
  opts = {
    -- render markdown in buffer on open/filetype
    enabled = true,
  },
}
