return {
  'jghauser/follow-md-links.nvim',
  lazy = false,
  config = function()
    -- Load eagerly and override its <CR> mapping on FileType so the mapping
    -- carries a description for which-key and :map inspection.
    vim.api.nvim_create_autocmd('FileType', {
      pattern = { 'markdown', 'md' },
      callback = function(args)
        vim.keymap.set('n', '<CR>', function()
          require('follow-md-links').follow_link()
        end, { buffer = args.buf, desc = 'Follow Markdown link' })
      end,
    })
  end,
}
