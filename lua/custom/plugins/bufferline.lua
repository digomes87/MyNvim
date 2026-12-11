-- Configuração do bufferline

return {
  {
    'akinsho/bufferline.nvim',
    event = 'VeryLazy',
    version = '*',
    dependencies = 'nvim-tree/nvim-web-devicons',
    opts = {
      options = {
        diagnostics = 'nvim_lsp',
        diagnostics_indicator = function(_, _, diag)
          local parts = {}
          if diag.error then table.insert(parts, ' ' .. diag.error) end
          if diag.warning then table.insert(parts, ' ' .. diag.warning) end
          return table.concat(parts, ' ')
        end,
        indicator = { style = 'icon', icon = '▎' },
        buffer_close_icon = '󰅖',
        modified_icon = '●',
        close_icon = '',
        left_trunc_marker = '',
        right_trunc_marker = '',
        offsets = {
          {
            filetype = 'neo-tree',
            text = '󰙅 Explorer',
            highlight = 'Directory',
            separator = true,
          },
        },
      },
    },
  },
}
