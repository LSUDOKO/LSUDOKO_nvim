<div align="center">

<img src="assets/dashboard.jpg" width="100%" alt="LSUDOKO_nvim dashboard"/>

# LSUDOKO_nvim

**A fast, good-looking Neovim config for full-stack and Web3 work.**
Transparent catppuccin, a snacks dashboard, a floating command line and 13 language servers, all lazy-loaded.

<p>
  <a href="https://neovim.io"><img src="https://img.shields.io/badge/Neovim-0.11%2B-57A143?style=for-the-badge&logo=neovim&logoColor=white" alt="Neovim 0.11+"/></a>
  <a href="https://github.com/folke/lazy.nvim"><img src="https://img.shields.io/badge/lazy.nvim-44%20plugins-cba6f7?style=for-the-badge&logo=lua&logoColor=white" alt="44 plugins"/></a>
  <a href="https://github.com/catppuccin/nvim"><img src="https://img.shields.io/badge/theme-catppuccin%20mocha-f5c2e7?style=for-the-badge" alt="catppuccin"/></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/LSUDOKO/LSUDOKO_nvim?style=for-the-badge&color=89b4fa" alt="MIT"/></a>
  <a href="https://github.com/LSUDOKO/LSUDOKO_nvim/stargazers"><img src="https://img.shields.io/github/stars/LSUDOKO/LSUDOKO_nvim?style=for-the-badge&color=f9e2af" alt="stars"/></a>
</p>

<samp>~70 ms startup · 44 plugins · 13 language servers · one file per plugin</samp>

[Install](#install) · [Gallery](#gallery) · [Features](#features) · [Get the look](#get-the-look) · [Keymaps](#keymaps) · [Plugins](#plugins)

</div>

---

## Install

**One line** (backs up your current config first, never deletes it):

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/LSUDOKO/LSUDOKO_nvim/main/install.sh)
```

**Or by hand:**

```bash
# Back up an existing config, if you have one
mv ~/.config/nvim ~/.config/nvim.bak
mv ~/.local/share/nvim ~/.local/share/nvim.bak

git clone https://github.com/LSUDOKO/LSUDOKO_nvim.git ~/.config/nvim
nvim
```

On first start `lazy.nvim` installs every plugin at the exact commit in `lazy-lock.json`. Then get
the language servers, linters and formatters:

```vim
:MasonToolsInstall
:checkhealth
```

**Try it without touching your own config:**

```bash
git clone https://github.com/LSUDOKO/LSUDOKO_nvim.git ~/.config/lsudoko-nvim
NVIM_APPNAME=lsudoko-nvim nvim
```

### Requirements

| Need | Why |
| :--- | :--- |
| Neovim **0.11+** | Uses `vim.lsp.config`, `vim.lsp.enable` and `vim.diagnostic.jump` |
| `git` | Installs plugins, powers gitsigns |
| A **Nerd Font** (e.g. JetBrainsMono Nerd Font) | Icons in the dashboard, statusline and file tree |
| `ripgrep`, `fd` | Live grep and file search |
| A C compiler, `make` | Builds treesitter parsers and LuaSnip |
| `bat` *(optional)* | Syntax-highlighted previews (falls back to a built-in previewer) |
| `pokemon-colorscripts` *(optional)* | The Gengar on the dashboard (skipped if missing) |

```bash
# Arch
sudo pacman -S neovim git ripgrep fd bat make gcc ttf-jetbrains-mono-nerd
yay -S pokemon-colorscripts-git
# macOS
brew install neovim git ripgrep fd bat font-jetbrains-mono-nerd-font
# Ubuntu / Debian (use the Neovim AppImage or PPA for 0.11+)
sudo apt install git ripgrep fd-find bat build-essential
```

## Gallery

<table>
  <tr>
    <td align="center"><b>Editing with the file tree</b><br/><img src="assets/editor.jpg" width="100%"/></td>
    <td align="center"><b>Fuzzy finder with preview</b><br/><img src="assets/finder.jpg" width="100%"/></td>
  </tr>
  <tr>
    <td align="center"><b>Floating command line</b><br/><img src="assets/cmdline.jpg" width="100%"/></td>
    <td align="center"><b>Which-key: every mapping one keypress away</b><br/><img src="assets/whichkey.jpg" width="100%"/></td>
  </tr>
  <tr>
    <td align="center" colspan="2"><b>lazy.nvim: 44 plugins, most loaded only when needed</b><br/><img src="assets/lazy.jpg" width="70%"/></td>
  </tr>
</table>

## Features

- **Transparent catppuccin mocha.** Every window, float and the tree are see-through, so your terminal blur and wallpaper show behind the code.
- **Dashboard** (snacks.nvim) with the LSUDOKO logo, quick actions, recent files, projects and a pixel-art Gengar.
- **Floating command line and messages** (noice.nvim), with LSP hover and docs in bordered popups.
- **Bubble statusline** showing mode, git branch and diff, diagnostics, attached language servers and position.
- **Rainbow brackets, animated indent guides, smooth scrolling** and a floating file name in each window.
- **13 language servers** through the native `vim.lsp.enable` API, plus one `efm` instance for linting and format-on-save.
- **fzf-lua** for files, grep, symbols, diagnostics and git; **which-key** to discover the rest.
- **Run the current file** in a terminal with one key (C, C++, Rust, Go, Java, Python, JS/TS, Lua, Bash).
- **Free AI completion** with windsurf (Codeium).
- **Fast:** around 70 ms to the dashboard; most plugins load on an event, command or key.

## Get the look

The blur in the screenshots comes from the terminal, not Neovim. Neovim draws no background, so
whatever your terminal shows behind the text shows behind the code.

**kitty** (`~/.config/kitty/kitty.conf`):

```conf
font_family         JetBrainsMono Nerd Font Mono
font_size           12
background_opacity  0.55
dynamic_background_opacity yes
cursor_trail        1
```

**Hyprland** (blur behind transparent windows):

```lua
-- hyprland.lua (Hyprland 0.57+, inside hl.config({ ... }))
decoration = {
  rounding = 14,
  blur = { enabled = true, size = 6, passes = 3, new_optimizations = true, popups = true },
},
```

```ini
# hyprland.conf (older versions)
decoration {
  rounding = 12
  blur {
    enabled = true
    size = 8
    passes = 3
  }
}
```

On macOS, set `background_blur 30` in kitty, or use WezTerm / Ghostty with their opacity and blur
options. Prefer a solid background? Set `transparent_background = false` in
`lua/plugins/theme.lua`.

## Layout

```
.
├── init.lua                  Entry point — hands off to config.lazy
├── lazy-lock.json            Pinned plugin revisions (commit this)
└── lua
    ├── config
    │   ├── autocmds.lua      Event-driven behaviour
    │   ├── globals.lua       Leader keys — must load first
    │   ├── keymaps.lua       Plugin-independent mappings
    │   ├── lazy.lua          Bootstrap and plugin manager setup
    │   └── options.lua       Native Neovim options
    ├── plugins               One file per plugin, returning a lazy.nvim spec
    ├── servers               One file per language server, plus efm
    └── utils
        ├── diagnostics.lua   Diagnostic signs, virtual text and float styling
        ├── lsp.lua           Buffer-local LSP keymaps, set on LspAttach
        └── runner.lua        Compile-and-run for the current file
```

Adding a plugin means dropping a new file into `lua/plugins/` — `lazy.nvim` imports the whole
directory, so nothing else needs to change.

Adding a language server means dropping a file into `lua/servers/` that returns a function
taking `capabilities`, then adding its name to the `servers` list in `lua/servers/init.lua`.
The filename must match the name passed to `vim.lsp.enable`.

## Keymaps

Leader is <kbd>Space</kbd>. Press <kbd>Space</kbd> and pause to let `which-key` show what is
available, or <kbd>Space</kbd><kbd>f</kbd><kbd>k</kbd> to search every mapping.

### Navigation

| Key | Action |
| :--- | :--- |
| <kbd>Ctrl</kbd>+<kbd>h/j/k/l</kbd> | Move between windows |
| <kbd>Shift</kbd>+<kbd>h</kbd> / <kbd>Shift</kbd>+<kbd>l</kbd> | Previous / next buffer |
| <kbd>Ctrl</kbd>+<kbd>d</kbd> / <kbd>Ctrl</kbd>+<kbd>u</kbd> | Half page down / up, centred |
| <kbd>n</kbd> / <kbd>N</kbd> | Next / previous search result, centred |
| <kbd>Alt</kbd>+<kbd>j</kbd> / <kbd>Alt</kbd>+<kbd>k</kbd> | Move the line or selection |

### Finding

| Key | Action |
| :--- | :--- |
| `<leader><leader>` | Find files |
| `<leader>ff` | Find files |
| `<leader>fg` | Live grep |
| `<leader>fb` | Buffers |
| `<leader>fr` | Recent files |
| `<leader>fw` | Grep the word under the cursor |
| `<leader>/` | Search within the current buffer |
| `<leader>fk` | Search keymaps |
| `<leader>ft` | Find TODO comments |
| `<leader>fR` | Resume the last picker |

### LSP

Buffer-local; active once a language server attaches.

| Key | Action |
| :--- | :--- |
| `gd` / `gD` | Goto definition / declaration |
| `gr` | References |
| `gi` / `gy` | Goto implementation / type definition |
| <kbd>K</kbd> | Hover documentation |
| <kbd>Ctrl</kbd>+<kbd>s</kbd> | Signature help |
| `<leader>rn` | Rename symbol |
| `<leader>ca` | Code action |
| `<leader>lf` | Format buffer |
| `<leader>oi` | Organise imports |
| `<leader>uh` | Toggle inlay hints |
| `[d` / `]d` | Previous / next diagnostic |
| `<leader>D` | Line diagnostics in a float |

### Git

| Key | Action |
| :--- | :--- |
| `[h` / `]h` | Previous / next hunk |
| `<leader>hs` / `<leader>hr` | Stage / reset hunk |
| `<leader>hp` | Preview hunk |
| `<leader>hb` | Blame line |
| `<leader>hd` | Diff against the index |
| `<leader>ht` | Toggle inline blame |
| `<leader>gs` / `<leader>gc` | Git status / commits |

### Diagnostics & windows

| Key | Action |
| :--- | :--- |
| `<leader>xx` | Workspace diagnostics (Trouble) |
| `<leader>xX` | Buffer diagnostics |
| `<leader>xs` | Symbol outline |
| `<leader>e` / `<leader>m` | Toggle / focus the file explorer |
| `<leader>sv` / `<leader>sh` | Split vertically / horizontally |
| `<leader>bd` | Delete buffer, keep the window layout |

### Terminal & running code

| Key | Action |
| :--- | :--- |
| <kbd>Ctrl</kbd>+<kbd>\\</kbd> | Toggle the floating terminal (works from any mode) |
| `<leader>tf` / `<leader>th` / `<leader>tv` | Terminal — float / horizontal / vertical |
| `<leader>t1` … `<leader>t3` | Numbered terminals, kept side by side |
| `<leader>tt` | Plain terminal in a split |
| `<leader>tg` | Lazygit |
| `<leader>rr` | **Run the current file** |
| <kbd>Esc</kbd> or <kbd>Esc</kbd><kbd>Esc</kbd> | Leave terminal mode |
| <kbd>q</kbd> | Close a finished run window (normal mode) |

`<leader>rr` saves the buffer, compiles it if the language needs compiling, and runs it in a
terminal split — so programs that read **stdin still work**, and a failed compile stops before
running. Binaries are written to Neovim's cache directory, never beside your source.

| Filetype | Command |
| :--- | :--- |
| C | `gcc -Wall -O2` |
| C++ | `g++ -std=c++17 -Wall -O2` |
| Rust | `rustc` |
| Go | `go run` |
| Java | `javac` then `java` |
| Python | `python3 -u` |
| JavaScript | `node` |
| TypeScript | `npx tsx` |
| Bash | `bash` |
| Lua | `lua` |

Add or change a language by editing the `commands` table in `lua/utils/runner.lua`.

### Toggles

| Key | Action |
| :--- | :--- |
| `<leader>uw` | Line wrap |
| `<leader>us` | Spell check |
| `<leader>ud` | Diagnostics |

## Language support

Language servers are configured in `lua/servers/` and enabled through `vim.lsp.enable`.

| Language | Server | Linter | Formatter |
| :--- | :--- | :--- | :--- |
| Lua | `lua_ls` | luacheck | stylua |
| Python | `pyright` | flake8 | black |
| Go | `gopls` | revive | gofumpt |
| Rust | `rust_analyzer` | clippy | rustfmt |
| TypeScript / JavaScript | `ts_ls` | eslint_d | prettierd |
| C / C++ | `clangd` | cpplint | clang-format |
| Solidity | `solidity_ls_nomicfoundation` | solhint | prettierd |
| Bash | `bashls` | shellcheck | shfmt |
| JSON | `jsonls` | eslint_d | fixjson |
| YAML | `yamlls` | — | — |
| Dockerfile | `dockerls` | hadolint | — |
| HTML / CSS | `emmet_ls` | — | prettierd |
| Tailwind | `tailwindcss` | — | — |

Linting and formatting are routed through a single
[`efm-langserver`](https://github.com/mattn/efm-langserver) instance, so there is one
formatting path rather than a second plugin competing with the LSP client.

### Format on save

Formatting runs on `BufWritePre` through `efm`, **synchronously** — an asynchronous format can
resolve after the write has already completed, which silently discards the result.

To turn it off:

```vim
:FormatDisable    " globally
:FormatDisable!   " current buffer only
:FormatEnable     " back on
```

## Plugins

All 44, pinned in `lazy-lock.json`. Each one lives in its own file under `lua/plugins/`.

| Group | Plugin | What it does |
| :--- | :--- | :--- |
| Core | [lazy.nvim](https://github.com/folke/lazy.nvim) | Plugin manager, lockfile-pinned |
| Core | [plenary.nvim](https://github.com/nvim-lua/plenary.nvim) | Lua helpers other plugins need |
| Look | [catppuccin](https://github.com/catppuccin/nvim) | Transparent mocha colourscheme |
| Look | [nightfox.nvim](https://github.com/EdenEast/nightfox.nvim) | Previous duskfox theme, kept for `:colorscheme duskfox` |
| Look | [snacks.nvim](https://github.com/folke/snacks.nvim) | Dashboard, notifications, indent guides, smooth scroll, input |
| Look | [noice.nvim](https://github.com/folke/noice.nvim) | Floating command line, search and messages |
| Look | [nui.nvim](https://github.com/MunifTanjim/nui.nvim) | UI components for noice |
| Look | [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim) | Rounded bubble statusline |
| Look | [bufferline.nvim](https://github.com/akinsho/bufferline.nvim) | Buffer tabs |
| Look | [incline.nvim](https://github.com/b0o/incline.nvim) | Floating file name in each window |
| Look | [rainbow-delimiters.nvim](https://github.com/HiPhish/rainbow-delimiters.nvim) | Rainbow brackets |
| Look | [nvim-web-devicons](https://github.com/nvim-tree/nvim-web-devicons) | File type icons |
| Editor | [nvim-tree.lua](https://github.com/nvim-tree/nvim-tree.lua) | File explorer |
| Editor | [fzf-lua](https://github.com/ibhagwan/fzf-lua) | Fuzzy finder for files, grep, LSP, git |
| Editor | [which-key.nvim](https://github.com/folke/which-key.nvim) | Pops up available keymaps |
| Editor | [trouble.nvim](https://github.com/folke/trouble.nvim) | Diagnostics and quickfix list |
| Editor | [todo-comments.nvim](https://github.com/folke/todo-comments.nvim) | Highlights TODO / FIXME / NOTE |
| Editor | [toggleterm.nvim](https://github.com/akinsho/toggleterm.nvim) | Floating and split terminals |
| Editor | [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim) | Git signs, hunks and blame |
| Editing | [mini.ai](https://github.com/echasnovski/mini.ai) | Better `a` / `i` text objects |
| Editing | [mini.surround](https://github.com/echasnovski/mini.surround) | Add / change / delete surroundings |
| Editing | [mini.comment](https://github.com/echasnovski/mini.comment) | `gc` commenting |
| Editing | [mini.pairs](https://github.com/echasnovski/mini.pairs) | Auto-close brackets and quotes |
| Editing | [mini.move](https://github.com/echasnovski/mini.move) | Move lines with Alt+hjkl |
| Editing | [mini.cursorword](https://github.com/echasnovski/mini.cursorword) | Underline the word under the cursor |
| Editing | [mini.trailspace](https://github.com/echasnovski/mini.trailspace) | Show and trim trailing whitespace |
| Editing | [mini.bufremove](https://github.com/echasnovski/mini.bufremove) | Close buffers without breaking layout |
| Syntax | [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) | Parsing, highlighting, folds |
| Syntax | [nvim-treesitter-textobjects](https://github.com/nvim-treesitter/nvim-treesitter-textobjects) | Function / class text objects |
| Syntax | [nvim-treesitter-context](https://github.com/nvim-treesitter/nvim-treesitter-context) | Sticky current function header |
| LSP | [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) | Server defaults for `vim.lsp.config` |
| LSP | [mason.nvim](https://github.com/mason-org/mason.nvim) | Installs servers, linters, formatters |
| LSP | [mason-tool-installer.nvim](https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim) | Installs the whole tool list in one go |
| LSP | [efmls-configs-nvim](https://github.com/creativenull/efmls-configs-nvim) | Linters and formatters through efm |
| Completion | [nvim-cmp](https://github.com/hrsh7th/nvim-cmp) | Completion engine |
| Completion | [cmp-nvim-lsp](https://github.com/hrsh7th/cmp-nvim-lsp) | LSP source |
| Completion | [cmp-nvim-lsp-signature-help](https://github.com/hrsh7th/cmp-nvim-lsp-signature-help) | Function signature hints |
| Completion | [cmp-buffer](https://github.com/hrsh7th/cmp-buffer) | Words from open buffers |
| Completion | [cmp-path](https://github.com/hrsh7th/cmp-path) | File paths |
| Completion | [cmp_luasnip](https://github.com/saadparwaiz1/cmp_luasnip) | Snippet source |
| Completion | [LuaSnip](https://github.com/L3MON4D3/LuaSnip) | Snippet engine |
| Completion | [friendly-snippets](https://github.com/rafamadriz/friendly-snippets) | Ready-made snippets for many languages |
| Completion | [lspkind.nvim](https://github.com/onsails/lspkind.nvim) | Icons in the completion menu |
| AI | [windsurf.nvim](https://github.com/Exafunction/windsurf.nvim) | Free AI code completion (Codeium, needs `:Codeium Auth`) |

## Update and uninstall

```vim
:Lazy sync            " update plugins, then commit lazy-lock.json if you track it
:MasonToolsUpdate     " update servers and tools
```

To remove it, delete `~/.config/nvim` and `~/.local/share/nvim`, then move your `.bak` folders back.

## Notes

**Treesitter is pinned to `master`.** Upstream has archived that branch in favour of `main`,
which is a breaking rewrite with a different setup API. `master` is stable and remains the
right place to sit until `main` settles; migrating means rewriting
`lua/plugins/nvim-treesitter.lua`.

**Mason's bin directory is prepended to Neovim's `PATH`** in `lua/config/options.lua`, so
servers resolve without depending on your shell profile.

**The theme is transparent by default.** To use a solid background, set
`transparent_background = false` in `lua/plugins/theme.lua`. `:colorscheme duskfox` brings back
the previous look.

**The dashboard art needs `pokemon-colorscripts`.** Without it the right pane just skips the
picture.

## License

[MIT](LICENSE)
