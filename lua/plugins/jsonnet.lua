-- Jsonnet support. LazyVim has no extra for it, so this mirrors what one would set up.
-- Neovim already maps *.jsonnet and *.libsonnet to the `jsonnet` filetype.
--
-- jsonnet-language-server provides both linting and formatting. It comes from the global
-- mise config (~/.config/mise/config.toml), not Mason.
-- No conform formatter is listed for jsonnet, so LazyVim's format-on-save falls back
-- to the LSP, which formats with the same library as jsonnetfmt.

return {
  {
    "nvim-treesitter/nvim-treesitter",
    -- ensure_installed is an `opts_extend` list, so this appends to LazyVim's parsers.
    opts = { ensure_installed = { "jsonnet" } },
  },

  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        jsonnet_ls = {
          mason = false, -- start jsonnet-language-server from PATH instead of installing it with Mason
          settings = {
            -- Syntax errors are always reported; these add jsonnet-lint warnings
            -- (unused variables etc.) and errors from evaluating the file.
            enable_lint_diagnostics = true,
            enable_eval_diagnostics = true,
          },
        },
      },
    },
  },
}
