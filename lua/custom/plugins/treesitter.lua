-- Configuração personalizada do treesitter

return {
  {
    'nvim-treesitter/nvim-treesitter',
    main = 'nvim-treesitter.configs',
    lazy = false,
    build = ':TSUpdate',
    opts = {
      ensure_installed = {
        'typescript',
        'javascript',
        'python',
        'bash',
        'c',
        'cpp',
        'diff',
        'html',
        'lua',
        'luadoc',
        'markdown',
        'markdown_inline',
        'query',
        'vim',
        'vimdoc',
        'rust',
        'go',
        'gomod',
        'gowork',
        'gosum',
        'java',
      },
      auto_install = true,
      highlight = {
        enable = true,
        additional_vim_regex_highlighting = { 'ruby' },
        disable = { 'markdown', 'markdown_inline', 'latex' },
      },
      indent = { enable = true, disable = { 'ruby' } },
    },
  },
}
