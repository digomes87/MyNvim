local M = {}
local state = {} -- { [bufnr] = { page, total, path, img, tmp_png, req_id } }
local ns = vim.api.nvim_create_namespace 'pdf-indicator'

local function cleanup_tmp(s)
  if s and s.tmp_png then
    pcall(os.remove, s.tmp_png)
    s.tmp_png = nil
  end
end

local function get_page_count(path)
  if vim.fn.executable 'pdfinfo' == 0 then return 1 end
  local out = vim.fn.system { 'pdfinfo', path }
  return tonumber(out:match 'Pages:%s*(%d+)') or 1
end

local function render(bufnr, page)
  local s = state[bufnr]
  if not s then return end
  local ok, image = pcall(require, 'image')
  if not ok then
    vim.notify('[pdf] image.nvim não disponível', vim.log.levels.WARN)
    return
  end

  s.req_id = (s.req_id or 0) + 1
  local req_id = s.req_id
  local tmp = vim.fn.tempname()
  local png = tmp .. '.png'

  vim.system({
    'pdftoppm',
    '-r',
    '200',
    '-f',
    tostring(page),
    '-l',
    tostring(page),
    '-png',
    '-singlefile',
    s.path,
    tmp,
  }, {}, function()
    vim.schedule(function()
      local cur = state[bufnr]
      if not cur or cur.req_id ~= req_id or not vim.api.nvim_buf_is_valid(bufnr) then
        pcall(os.remove, png)
        return
      end

      if vim.fn.filereadable(png) == 0 then
        vim.notify(string.format('[pdf] falha ao converter página %d', page), vim.log.levels.WARN)
        return
      end

      if cur.img then
        pcall(function() cur.img:clear() end)
        cur.img = nil
      end
      cleanup_tmp(cur)
      cur.tmp_png = png

      local winid = vim.fn.bufwinid(bufnr)
      if winid == -1 then return end
      local win_width = vim.api.nvim_win_get_width(winid)
      local win_height = vim.api.nvim_win_get_height(winid)

      local img = image.from_file(png, {
        buffer = bufnr,
        window = winid,
        with_virtual_padding = true,
      })
      if not img then
        vim.notify('[pdf] image.from_file retornou nil', vim.log.levels.WARN)
        return
      end

      img:render { x = 0, y = 0, width = win_width, height = win_height - 1 }
      cur.img = img
      cur.page = page

      vim.api.nvim_buf_clear_namespace(bufnr, ns, 0, -1)
      vim.api.nvim_buf_set_extmark(bufnr, ns, 0, 0, {
        virt_text = { { string.format(' página %d / %d ', page, cur.total), 'Comment' } },
        virt_text_pos = 'right_align',
      })
    end)
  end)
end

function M.setup()
  local pdf_group = vim.api.nvim_create_augroup('pdf-viewer', { clear = true })

  vim.api.nvim_create_autocmd('BufReadPost', {
    group = pdf_group,
    pattern = '*.pdf',
    callback = function()
      if vim.env.TERM ~= 'xterm-kitty' then return end
      if vim.fn.executable 'pdftoppm' == 0 then
        vim.notify('[pdf] instale: brew install poppler', vim.log.levels.WARN)
        return
      end

      local bufnr = vim.api.nvim_get_current_buf()
      local winid = vim.api.nvim_get_current_win()
      local path = vim.api.nvim_buf_get_name(bufnr)

      -- Limpa o conteúdo binário do buffer e configura como viewer
      vim.bo[bufnr].modifiable = true
      vim.bo[bufnr].swapfile = false
      vim.bo[bufnr].undolevels = -1
      vim.api.nvim_buf_set_lines(bufnr, 0, -1, false, { '' })
      vim.bo[bufnr].modified = false
      vim.bo[bufnr].modifiable = false

      vim.wo[winid].number = false
      vim.wo[winid].relativenumber = false
      vim.wo[winid].signcolumn = 'no'
      vim.wo[winid].wrap = false

      state[bufnr] = { page = 1, total = get_page_count(path), path = path, img = nil }

      vim.schedule(function() render(bufnr, 1) end)

      local function map(lhs, fn)
        vim.keymap.set('n', lhs, fn, { buffer = bufnr, silent = true })
      end

      map('j', function()
        local s = state[bufnr]
        if s and s.page < s.total then
          vim.schedule(function() render(bufnr, s.page + 1) end)
        end
      end)

      map('k', function()
        local s = state[bufnr]
        if s and s.page > 1 then
          vim.schedule(function() render(bufnr, s.page - 1) end)
        end
      end)

      map('gg', function()
        local s = state[bufnr]
        if not s then return end
        local target = vim.v.count > 0 and vim.v.count or 1
        vim.schedule(function() render(bufnr, math.max(1, math.min(target, s.total))) end)
      end)

      map('G', function()
        local s = state[bufnr]
        if not s then return end
        local target = vim.v.count > 0 and vim.v.count or s.total
        vim.schedule(function() render(bufnr, math.max(1, math.min(target, s.total))) end)
      end)
    end,
  })

  vim.api.nvim_create_autocmd('BufDelete', {
    group = pdf_group,
    callback = function(ev)
      local s = state[ev.buf]
      if s and s.img then pcall(function() s.img:clear() end) end
      cleanup_tmp(s)
      state[ev.buf] = nil
    end,
  })
end

return M
