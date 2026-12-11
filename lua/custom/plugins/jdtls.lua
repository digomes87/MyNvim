-- Suporte completo a Java (LSP, refactors, testes e debug via nvim-jdtls)
return {
  'mfussenegger/nvim-jdtls',
  ft = { 'java' },
  dependencies = {
    'mfussenegger/nvim-dap',
    'saghen/blink.cmp',
  },
  config = function()
    local function start_jdtls()
      local jdtls = require 'jdtls'
      local mason_dir = vim.fn.stdpath 'data' .. '/mason'
      local jdtls_bin = mason_dir .. '/bin/jdtls'
      if vim.fn.executable(jdtls_bin) == 0 then
        if vim.fn.executable 'jdtls' == 1 then
          jdtls_bin = 'jdtls'
        else
          vim.notify('[jdtls] aguarde o Mason instalar jdtls ou rode :MasonInstall jdtls', vim.log.levels.WARN)
          return
        end
      end

      local root_dir = vim.fs.root(0, { 'gradlew', 'mvnw', 'pom.xml', 'build.gradle', 'build.gradle.kts', '.git' })
        or vim.fn.getcwd()
      local project_name = vim.fn.fnamemodify(root_dir, ':p:h:t')
      local workspace_dir = vim.fn.stdpath 'cache' .. '/jdtls/workspaces/' .. project_name

      -- Bundles de debug e testes (instalados via Mason)
      local bundles = {}
      local debug_jar = vim.fn.glob(mason_dir .. '/packages/java-debug-adapter/extension/server/com.microsoft.java.debug.plugin-*.jar', true)
      if debug_jar ~= '' then table.insert(bundles, debug_jar) end
      local test_jars = vim.fn.glob(mason_dir .. '/packages/java-test/extension/server/*.jar', true)
      if test_jars ~= '' then
        for _, jar in ipairs(vim.split(test_jars, '\n')) do
          if jar ~= '' then table.insert(bundles, jar) end
        end
      end

      local capabilities = vim.lsp.protocol.make_client_capabilities()
      local ok_blink, blink = pcall(require, 'blink.cmp')
      if ok_blink and type(blink.get_lsp_capabilities) == 'function' then
        capabilities = vim.tbl_deep_extend('force', capabilities, blink.get_lsp_capabilities())
      end

      local config = {
        cmd = {
          jdtls_bin,
          '-data',
          workspace_dir,
        },
        root_dir = root_dir,
        capabilities = capabilities,
        init_options = {
          bundles = bundles,
        },
        settings = {
          java = {
            signatureHelp = { enabled = true },
            contentProvider = { preferred = 'fernflower' },
            inlayHints = {
              parameterNames = { enabled = 'all' },
            },
            completion = {
              favoriteStaticMembers = {
                'org.junit.jupiter.api.Assertions.*',
                'org.mockito.Mockito.*',
                'java.util.Objects.requireNonNull',
                'java.util.Objects.requireNonNullElse',
              },
            },
            sources = {
              organizeImports = {
                starThreshold = 9999,
                staticStarThreshold = 9999,
              },
            },
          },
        },
        on_attach = function(_, bufnr)
          if #bundles > 0 then
            jdtls.setup_dap { hotcodereplace = 'auto' }
            pcall(require('jdtls.dap').setup_dap_main_class_configs)
          end

          local map = function(mode, lhs, rhs, desc)
            vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = 'Java: ' .. desc })
          end

          map('n', '<leader>jo', jdtls.organize_imports, '[O]rganize imports')
          map('n', '<leader>jv', jdtls.extract_variable, 'Extract [V]ariable')
          map('v', '<leader>jv', function() jdtls.extract_variable(true) end, 'Extract [V]ariable')
          map('n', '<leader>jc', jdtls.extract_constant, 'Extract [C]onstant')
          map('v', '<leader>jc', function() jdtls.extract_constant(true) end, 'Extract [C]onstant')
          map('v', '<leader>jm', function() jdtls.extract_method(true) end, 'Extract [M]ethod')
          map('n', '<leader>jt', jdtls.test_nearest_method, '[T]est nearest method')
          map('n', '<leader>jT', jdtls.test_class, '[T]est class')
        end,
      }

      jdtls.start_or_attach(config)
    end

    vim.api.nvim_create_autocmd('FileType', {
      group = vim.api.nvim_create_augroup('custom-jdtls', { clear = true }),
      pattern = 'java',
      callback = start_jdtls,
    })

    -- Inicia imediatamente no primeiro buffer Java que disparou o lazy load
    if vim.bo.filetype == 'java' then start_jdtls() end
  end,
}
