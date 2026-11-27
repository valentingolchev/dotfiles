return {
  -- https://github.com/vim-test/vim-test
  'vim-test/vim-test',
  dependencies = {
    'nvim-lua/plenary.nvim',
  },
  config = function()
    -- run tests in a kitty floating/split window
    vim.g['test#strategy'] = 'kitty'

    -- per-language executables
    vim.g['test#elixir#exunit#executable'] = 'mix test'
    vim.g['test#erlang#eunit#executable'] = 'rebar3 eunit'
    vim.g['test#clojure#lein#executable'] = 'lein test'
    vim.g['test#go#gotest#executable'] = 'go test ./...'
    vim.g['test#rust#cargotest#executable'] = 'cargo test'
    vim.g['test#lua#busted#executable'] = 'busted'
    vim.g['test#gleam#gleamtest#executable'] = 'gleam test'
  end,
}
