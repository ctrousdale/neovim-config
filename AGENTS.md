# Neovim (nvim/)

## Overview
Neovim configuration entrypoint and plugin bootstrap.

## Where To Look
- Entry: `nvim/init.lua`
- Plugin bootstrap: `nvim/lua/lazy-bootstrap.lua`
- Plugin list: `nvim/lua/lazy-plugins.lua`
- Language tooling: `nvim/lua/config/languages/` (one descriptor per language for LSP, formatters, and linters)
- LSP lifecycle: `nvim/lua/config/lsp/servers.lua`
- Formatter lifecycle: `nvim/lua/plugins/conform.lua`
- Linter lifecycle: `nvim/lua/plugins/lint.lua`

## Guardrails
- `nvim/lazy-lock.json` is managed by lazy.nvim; do not hand-edit it. Home Manager links to the mutable submodule copy rather than putting it in the Nix store.

## Plugin Revisions and Rollbacks

The `nvim` submodule tracks the configuration and its plugin lockfile together. A fresh bootstrap installs lazy.nvim at the lockfile revision. Existing installations are left alone at startup; use `:Lazy update` to update plugins and review the resulting lockfile diff.

To roll back, check out the intended `nvim` submodule revision, including its lockfile. With Home Manager, deploy the matching Lua config too: the lockfile symlink follows the checkout immediately, but the deployed Lua files do not. Start a fresh Neovim session, run `:Lazy restore`, then restart Neovim to load the restored code. Neither a submodule checkout nor a Home Manager generation rollback rewinds installed plugins on its own.

If startup installs missing plugins and rewrites the lockfile, recover the intended lockfile from that submodule revision before running `:Lazy restore` in a fresh session.

## Notes
Plugin-specific configuration lives under `nvim/lua/plugins/`.
- Language descriptors are discovered relative to the active registry source. Formatter alternatives use Conform's `stop_after_first`; other formatter lists run in sequence.
- `:checkhealth config` reports missing language tools as optional warnings.
- NixOS provisions language tools through Home Manager; Mason remains available for tools installed on non-Nix machines.
- Tree-sitter highlighting starts for available parsers. Install parsers through Nix on NixOS and `:TSInstall` on other systems; keep parser and query versions compatible when updating plugins.
