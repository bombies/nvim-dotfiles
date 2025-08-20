return {
  'stevearc/conform.nvim',
  opts = {
    format_on_save = {
      timeout_ms = 500,
      lsp_format = "fallback",
    },
    formatters = {
      kulala = {
        command = 'kulala-fmt',
        args = { '$FILENAME', '--in-request-vars', '--separate-logical-blocks' },
        stdin = false,
      },
      xmlformatter = {
        command = 'xmlformat',
        args = { '--indent', '4', '--disable-inlineformatting', '-' },
      },
    },
    formatters_by_ft = {
      lua = { 'stylua' },
      -- Conform will run multiple formatters sequentially
      python = { 'ruff', 'black' },
      dart = { 'dart_format' },
      -- Use a sub-list to run only the first available formatter
      javascript = { 'eslint_d', 'prettierd' },
      typescript = { 'eslint_d', 'prettierd' },
      markdown = { 'prettierd' },
      json = { 'prettierd' },
      bash = { 'shfmt' },
      sh = { 'shfmt' },
      tex = { 'latexindent' },
      go = { 'gofumpt', 'goimports' },
      ruby = { 'rufo', 'rubocop' },
      rust = { 'rustfmt' },
      php = { 'php_cs_fixer' },
      http = { 'kulala' },
      yaml = { 'prettierd' },
      eruby = { 'erb_format' },
      xml = { 'xmlformatter' },
    },
  },
  keys = {
    -- Use the same keybinding as Neoformat
    {
      '<leader>fr',
      function()
        require('conform').format({ async = true, timeout = 500, lsp_format = "fallback" })
      end,
      desc = 'Format the current buffer',
    },
  },
}
