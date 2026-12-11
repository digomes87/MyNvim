return {
  'okuuva/auto-save.nvim',
  cmd = 'ASToggle',
  event = { 'InsertLeave' },
  opts = {
    enabled = true,
    trigger_events = {
      immediate_save = {},
      defer_save = { 'InsertLeave' }, -- Salva só ao sair do modo insert (evita goimports no meio da digitação)
      cancel_deferred_save = { 'InsertEnter' },
    },
    condition = function(buf)
      if not vim.api.nvim_buf_is_valid(buf) then return false end
      if vim.bo[buf].buftype ~= '' or not vim.bo[buf].modifiable then return false end
      return true
    end,
    debounce_delay = 2000,
  },
}
