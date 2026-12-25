return {
  'preservim/vim-markdown',
  dependencies = {
    'godlygeek/tabular',
  },
  init = function()
    -- Enable folding but not auto-folding (foldmethod=manual)
    vim.g.vim_markdown_folding_disabled = 0
    vim.g.vim_markdown_folding_style_pythonic = 1
    -- Fold H3 and higher (with pythonic style, level 3 = start folding at H3)
    vim.g.vim_markdown_folding_level = 2

    -- Conceal options
    vim.g.vim_markdown_conceal = 1
    vim.g.vim_markdown_conceal_code_blocks = 0

    -- Table formatting with tabular
    vim.g.vim_markdown_toc_autofit = 1 -- Auto-fit table of contents
  end,
  config = function()
    -- Re-register vim-markdown's default buffer-local mappings with
    -- descriptions so which-key can label them.
    local mappings = {
      { { 'n', 'v' }, ']]', '<Plug>Markdown_MoveToNextHeader', 'Next Markdown header' },
      { { 'n', 'v' }, '[[', '<Plug>Markdown_MoveToPreviousHeader', 'Previous Markdown header' },
      { { 'n', 'v' }, '][', '<Plug>Markdown_MoveToNextSiblingHeader', 'Next sibling Markdown header' },
      { { 'n', 'v' }, '[]', '<Plug>Markdown_MoveToPreviousSiblingHeader', 'Previous sibling Markdown header' },
      { { 'n', 'v' }, ']u', '<Plug>Markdown_MoveToParentHeader', 'Parent Markdown header' },
      { { 'n', 'v' }, ']h', '<Plug>Markdown_MoveToCurHeader', 'Current Markdown header' },
      { { 'n', 'v' }, 'gx', '<Plug>Markdown_OpenUrlUnderCursor', 'Open URL under cursor' },
      { { 'n', 'v' }, 'ge', '<Plug>Markdown_EditUrlUnderCursor', 'Edit URL under cursor' },
    }

    vim.api.nvim_create_autocmd('FileType', {
      pattern = 'markdown',
      callback = function(args)
        for _, mapping in ipairs(mappings) do
          vim.keymap.set(mapping[1], mapping[2], mapping[3], {
            buffer = args.buf,
            remap = true,
            silent = true,
            desc = mapping[4],
          })
        end
      end,
    })
  end,
}
