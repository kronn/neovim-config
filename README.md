# Neovim Config

I use Neovim (who could've guessed?). This is my config, which is based on
`kickstart.nvim` and uses Lua. There are still commented-out sprinkles of my
previous config, but I tried to keep it simpler after this fresh start.
I organized most things into single plugins to make reuse easier. Hopefully, at
least. Time and feedback will tell...

General settings are in [settings.lua](lua/kronn/settings.lua), key-mappings in
[keymaps.lua](lua/kronn/keymaps.lua), and auto-commands (surprisingly) in
[autocmds.lua](lua/kronn/autocmds.lua).

## Installation

```Nash
git clone https://github.com/kronn/neovim-config.git ~/.config/nvim
```

## Plugins

Plugin Manager: Lazy: `folke/lazy.nvim`

It should bootstrap itself.

### UI / Colors

Main Theme: Catppuccin (`catppuccin/nvim`)
Side Theme: OneDark (`navarasu/onedark.nvim`)

OneDark provides a keybinding to toggle between light and dark themes. If I work
from a well-lit place, a light theme is a good choice, and the keybinding makes
the switch easy. I might replace OneDark with [themery for switching the colorscheme](https://github.com/zaldih/themery.nvim?tab=readme-ov-file#example---alternate-between-2-themes).

Further UI Plugins include:
*   `lewis6991/gitsigns.nvim`
*   `folke/todo-comments.nvim`
*   `nvim-neo-tree/neo-tree.nvim`
*   `nvim-lualine/lualine.nvim`
*   `folke/which-key.nvim`

Fuzzy Finder: Telescope

Telescope Extensions:
*   `nvim-telescope/telescope-fzf-native.nvim` (dependency)
*   `nvim-telescope/telescope-ui-select.nvim` (dependency)

### Generic Tools
*   `jsongerber/thanks.nvim` (star all installed plugins on GitHub)
*   `folke/snacks.nvim` (a common toolbox / the other "mini.nvim")
*   `tommcdo/vim-exchange` (exchange two highlighted areas)
*   `echasnovski/mini.nvim` (a common toolbox / the other "snacks.nvim")
*   `monaqa/dial.nvim` (increment/decrement)
*   `m00qek/baleia.nvim` (colorize ANSI escape sequences)
*   `norcalli/nvim-colorizer.lua` (colorize Hex codes in CSS)
*   `AndrewRadev/splitjoin.vim` (switch between multiline and single-line)
*   `nvim-telekasten/telekasten.nvim` (Zettelkasten/Obsidian)

### Software Development

#### General Development Tools

*   `tpope/vim-sleuth`
*   `direnv/direnv.vim`
*   `tpope/vim-eunuch`
*   `windwp/nvim-autopairs`
*   `RRethy/nvim-treesitter-endwise`
*   `nvim-neotest/neotest` with `olimorris/neotest-rspec`
*   `FabijanZulj/blame.nvim`
*   `akinsho/git-conflict.nvim`
*   `pwntester/octo.nvim`
*   `topaxi/gh-actions.nvim`

#### Completion

Main Plugin: `hrsh7th/nvim-cmp`
Extensions:
*   `hrsh7th/cmp-nvim-lsp`
*   `hrsh7th/cmp-path`
*   `hrsh7th/cmp-cmdline`
*   `JMarkin/cmp-diag-codes`

Snippets: LuaSnip: `L3MON4D3/LuaSnip`
*   `saadparwaiz1/cmp_luasnip` (integration with nvim-cmp)
*   `honza/vim-snippets` (snippet collection, originally for snipmate,
    but can be imported)

Custom snippets are in my home directory (~/config/snippets, which is not
included here) and in [snippets.lua](lua/kronn/snippets.lua). Unless you need
to write licenses for `hitobito-code`, they might not be useful. However, it
serves as an example of connected placeholders.

#### LSP / Formatter

LSP Integration: Built-in integration
Configs: `neovim/nvim-lspconfig`
Formatter: `stevearc/conform.nvim`
Dependency Management:
*   `williamboman/mason.nvim`
*   `williamboman/mason-lspconfig.nvim`
*   `WhoIsSethDaniel/mason-tool-installer.nvim`

#### File Type Support

Syntax highlighting is mostly handled by Treesitter (`nvim-treesitter/nvim-treesitter`).

Further special cases include:
*   `cuducos/yaml.nvim`
*   `tpope/vim-rails`
*   `vim-ruby/vim-ruby`
*   `tpope/vim-rake`
*   `tpope/vim-bundler`
*   `vim-crystal/vim-crystal`
*   `cespare/vim-toml`
*   `mechatroner/rainbow_csv`
*   `fladson/vim-kitty`
*   `iamcco/markdown-preview.nvim`

### Automated Insecurity (AI) / Artificial Content Generator (ACG)

I experiment with local Ollama and Gemini for some tasks. Currently, this is
a mix of disappointment and regrets.

Integration is done with CodeCompanion, along with a few extensions I found in
the project's discussions. These are mostly feedback-related. There is a
progress spinner that comes packaged from
`franco-ruggeri/codecompanion-spinner.nvim` and a lengthy `init` function to
provide Fidget notifications.

After CodeCompanion receives an answer from the ACG, I want a notification, so
there is also an autocommand for that.

The MCPHub integration also adds more capabilities to the ACG. Since most of
the problems with LLMs are rooted in "not enough specific knowledge" and "not
being able to actually do things," MCPs are the truly exciting area of this
entire AI bubble.

I'm not entirely sure which parts of this (if any) will stick, but the
encapsulation in one file makes it easy to remove if needed.

## TODOs

*   [ ] `lua/kronn/plugins/lsp.lua`: port rubyschema over and make a PR at https://github.com/yippee-fun/rubyschema
