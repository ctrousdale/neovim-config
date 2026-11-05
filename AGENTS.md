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
- `nvim/lazy-lock.json` is managed by `lazy.nvim` (do not hand-edit; do not manage via Nix).

## Notes
Plugin-specific configuration lives under `nvim/lua/plugins/`.
- Language descriptors are discovered relative to the active registry source. Formatter alternatives use Conform's `stop_after_first`; other formatter lists run in sequence.
- `:checkhealth config` reports missing language tools as optional warnings.
- NixOS provisions language tools through Home Manager; Mason remains available for tools installed on non-Nix machines.
- Tree-sitter highlighting starts for available parsers. Install parsers through Nix on NixOS and `:TSInstall` on other systems; keep parser and query versions compatible when updating plugins.
