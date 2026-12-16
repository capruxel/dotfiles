# Dotfiles

Personal dotfiles managed with [chezmoi](https://www.chezmoi.io/).

> [!NOTE]
> Work in progress - more configurations coming soon.

## Tools

- **[Neovim (0.12+)](https://neovim.io/)**: configuration located in `dot_config/nvim`
- [editorconfig](https://editorconfig.org/): shared formatting rules, located in `dot_editorcinfig`
- [kasetto](https://github.com/pivoshenko/kasetto): AI agent skills, MCP servers and instructions, located in `dot_config/kasetto`. `chezmoi apply` runs `kasetto sync` when the configuration changes

## Usage

```sh
chezmoi init --apply capruxel
```

## Prerequisites

### Required:

- [chezmoi](https://www.chezmoi.io/) & `git`
- [Neovim](https://neovim.io/) `>= 0.13`
- `tree-sitter` CLI & a C compiler (for `nvim-treesitter` `main` branch)
- Node.js / `npm` (for Mason-managed language servers)

### Optional:

- [ripgrep](https://github.com/BurntSushi/ripgrep) (for `mini.pick` search)
- A [Nerd Font](https://www.nerdfonts.com) (configured with `Maple Mono NF CN` in Neovide)
- [matugen](https://github.com/InioX/matugen) (generates `~/.cache/matugen/nvim-colors.json` for the colorscheme)
- [kasetto](https://github.com/pivoshenko/kasetto) (syncs agent skills, MCP servers and instructions; skipped if not installed)

## Acknowledgements

- [Sin-cy/nvim-scratch](https://github.com/Sin-cy/nvim-scratch): for the Neovim configuration inspiration.
