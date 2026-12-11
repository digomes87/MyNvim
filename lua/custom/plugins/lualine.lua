-- Statusline visualmente aprimorada (substitui mini.statusline)
return {
  'nvim-lualine/lualine.nvim',
  event = 'VeryLazy',
  dependencies = { 'nvim-tree/nvim-web-devicons' },
  opts = function()
    local function lsp_client()
      local clients = vim.lsp.get_clients { bufnr = 0 }
      if #clients == 0 then return '' end
      local names = {}
      for _, client in ipairs(clients) do
        table.insert(names, client.name)
      end
      return ' ' .. table.concat(names, ', ')
    end

    return {
      options = {
        theme = 'auto', -- Acompanha catppuccin, tokyonight, kanagawa, cyberdream
        globalstatus = true, -- Barra única limpa mesmo com splits abertos
        component_separators = { left = '│', right = '│' },
        section_separators = { left = '', right = '' },
        disabled_filetypes = {
          statusline = { 'neo-tree' },
        },
      },
      sections = {
        lualine_a = {
          { 'mode', separator = { left = '' }, right_padding = 2 },
        },
        lualine_b = {
          { 'branch', icon = '' },
          {
            'diff',
            symbols = { added = ' ', modified = ' ', removed = ' ' },
          },
        },
        lualine_c = {
          { 'filetype', icon_only = true, separator = '', padding = { left = 1, right = 0 } },
          {
            'filename',
            path = 1, -- Caminho relativo curto
            symbols = { modified = ' ●', readonly = ' 󰌾', unnamed = '[Sem nome]' },
          },
        },
        lualine_x = {
          {
            'diagnostics',
            symbols = { error = ' ', warn = ' ', info = ' ', hint = '󰌵 ' },
          },
          { lsp_client },
        },
        lualine_y = {
          'encoding',
          'progress',
        },
        lualine_z = {
          { 'location', separator = { right = '' }, left_padding = 2 },
        },
      },
    }
  end,
}
