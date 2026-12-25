-- VimTeX: LaTeX editing in Neovim
-- Uses latexmk (continuous mode) for compilation and Zathura for viewing.
-- Save a .tex file while `\ll` is running to trigger auto-recompile and
-- have Zathura reload the PDF automatically.
return {
  {
    'lervag/vimtex',
    lazy = false, -- VimTeX must load eagerly; do not lazy-load it
    ft = { 'tex', 'latex', 'bib' },
    init = function()
      -- Viewer: Zathura (with SyncTeX support; auto-reloads on recompile)
      vim.g.vimtex_view_method = 'zathura'

      -- Compiler: latexmk in continuous mode (default for VimTeX)
      vim.g.vimtex_compiler_method = 'latexmk'
      vim.g.vimtex_compiler_latexmk = {
        aux_dir = '',
        out_dir = '',
        callback = 1,
        continuous = 1,
        executable = 'latexmk',
        hooks = {},
        options = {
          '-verbose',
          '-file-line-error',
          '-synctex=1',
          '-interaction=nonstopmode',
        },
      }

      -- Quickfix: only open on errors, not warnings
      vim.g.vimtex_quickfix_open_on_warning = 0

      -- Disable the default insert-mode mappings (they can conflict/surprise)
      vim.g.vimtex_imaps_enabled = 0

      -- Don't fold by default
      vim.g.vimtex_fold_enabled = 0
    end,
    config = function()
      -- VimTeX creates its default mappings without descriptions. Re-register
      -- its <leader>l mappings by target so which-key can label them.
      local descriptions = {
        ['<Plug>(vimtex-info)'] = 'VimTeX: Show info',
        ['<Plug>(vimtex-info-full)'] = 'VimTeX: Show info for all projects',
        ['<Plug>(vimtex-reload)'] = 'VimTeX: Reload scripts',
        ['<Plug>(vimtex-reload-state)'] = 'VimTeX: Reload buffer state',
        ['<Plug>(vimtex-toggle-main)'] = 'VimTeX: Toggle main file',
        ['<Plug>(vimtex-log)'] = 'VimTeX: Show message log',
        ['<Plug>(vimtex-context-menu)'] = 'VimTeX: Context menu',
        ['<Plug>(vimtex-compile)'] = 'VimTeX: Compile / toggle compilation',
        ['<Plug>(vimtex-compile-ss)'] = 'VimTeX: Single-shot compile',
        ['<Plug>(vimtex-compile-output)'] = 'VimTeX: Open compiler output',
        ['<Plug>(vimtex-compile-selected)'] = 'VimTeX: Compile selected text',
        ['<Plug>(vimtex-stop)'] = 'VimTeX: Stop compilation',
        ['<Plug>(vimtex-stop-all)'] = 'VimTeX: Stop all compilations',
        ['<Plug>(vimtex-errors)'] = 'VimTeX: Show errors',
        ['<Plug>(vimtex-clean)'] = 'VimTeX: Clean auxiliary files',
        ['<Plug>(vimtex-clean-full)'] = 'VimTeX: Clean including output',
        ['<Plug>(vimtex-status)'] = 'VimTeX: Show compilation status',
        ['<Plug>(vimtex-status-all)'] = 'VimTeX: Show status for all projects',
        ['<Plug>(vimtex-toc-open)'] = 'VimTeX: Open table of contents',
        ['<Plug>(vimtex-toc-toggle)'] = 'VimTeX: Toggle table of contents',
        ['<Plug>(vimtex-view)'] = 'VimTeX: View PDF',
        ['<Plug>(vimtex-reverse-search)'] = 'VimTeX: Reverse search',
      }

      vim.api.nvim_create_autocmd('FileType', {
        pattern = { 'tex', 'latex', 'bib' },
        callback = function(args)
          for _, mode in ipairs { 'n', 'x' } do
            for _, mapping in ipairs(vim.api.nvim_buf_get_keymap(args.buf, mode)) do
              local desc = descriptions[mapping.rhs]
              if mapping.buffer == 1 and desc then
                vim.keymap.set(mode, mapping.lhs, mapping.rhs, {
                  buffer = args.buf,
                  remap = true,
                  silent = true,
                  nowait = mapping.nowait == 1,
                  desc = desc,
                })
              end
            end
          end
        end,
      })
    end,
  },
}
