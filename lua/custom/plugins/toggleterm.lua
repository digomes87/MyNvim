return {
  {
    'akinsho/toggleterm.nvim',
    version = '*',
    cmd = { 'ToggleTerm', 'TermExec' },
    keys = {
      { '<C-/>', '<cmd>ToggleTerm direction=horizontal<CR>', mode = { 'n', 'i', 't' }, desc = 'Toggle terminal' },
      { '<C-_>', '<cmd>ToggleTerm direction=horizontal<CR>', mode = { 'n', 'i', 't' }, desc = 'Toggle terminal' },
    },
    config = function()
      require('toggleterm').setup {
        size = 18, -- Tamanho do split (altura)
        hide_numbers = true, -- Esconder números de linha no terminal
        shade_filetypes = {},
        shade_terminals = true,
        start_in_insert = true,
        persist_size = true,
        direction = 'horizontal',
        close_on_exit = true, -- Fechar janela quando o processo sair
        shell = vim.o.shell, -- Usa o shell padrão
      }

      local function set_terminal_keymaps()
        local opts = { buffer = 0 }
        -- Não mapeamos <Esc> aqui; programas interativos (vi, less, htop)
        -- precisam do Escape. Para sair do modo terminal use <Esc><Esc>.
        vim.keymap.set('t', '<C-h>', [[<Cmd>wincmd h<CR>]], opts)
        vim.keymap.set('t', '<C-j>', [[<Cmd>wincmd j<CR>]], opts)
        vim.keymap.set('t', '<C-k>', [[<Cmd>wincmd k<CR>]], opts)
        vim.keymap.set('t', '<C-l>', [[<Cmd>wincmd l<CR>]], opts)
      end

      vim.api.nvim_create_autocmd('TermOpen', {
        pattern = 'term://*',
        callback = set_terminal_keymaps,
      })
    end
  }
}
