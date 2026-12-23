# dotfiles

Configuration files for Ubuntu and macOS. Each folder is a [GNU Stow](https://www.gnu.org/software/stow/) package: Stow links its files into your home folder, so an edit in one place is an edit in the other. To get new changes, run `git pull` in `~/dotfiles`.

This repository is public. Do not add SSH keys, tokens or passwords to it.

## Packages

| Package | Configures | Used on |
| --- | --- | --- |
| `alacritty` | Terminal emulator; it opens tmux | Ubuntu, macOS |
| `tmux` | Terminal sessions and panes | Ubuntu, macOS |
| `nvim` | Neovim | Ubuntu, macOS |
| `starship` | Shell prompt | Ubuntu, macOS |
| `editorconfig` | Default editor settings | Ubuntu, macOS |
| `bash_ubuntu` | Bash | Ubuntu |
| `zsh` | Zsh | macOS |
| `bash_arch`, `hyprland`, `waybar`, `wofi`, `kitty`, `backgrounds` | Arch Linux desktop | Arch Linux |

`_old_stuff` holds files that are no longer in use.

## Setup

### Ubuntu

[ubuntup](https://github.com/emoriarty/ubuntup) does all of this: it installs the tools, clones this repository into `~/dotfiles`, links the packages, and installs the tmux and Neovim plugins. Follow [its README](https://github.com/emoriarty/ubuntup#usage) instead of this one. To update later, run it again.

### macOS

1. Install the tools:

   ```bash
   brew install stow tmux neovim starship mise ripgrep lazygit lazydocker
   brew install --cask alacritty font-fira-code-nerd-font
   ```

2. Clone and link:

   ```bash
   git clone https://github.com/emoriarty/dotfiles ~/dotfiles
   cd ~/dotfiles
   stow --target="$HOME" nvim tmux editorconfig starship alacritty zsh
   ```

   Stow stops if a file already exists. Move that file away and run it again.

3. `.zshenv` loads two files that are not in this repository. Create `~/.otherenv` with `touch ~/.otherenv`, and use it for variables that belong only to that machine. `~/.cargo/env` comes with [Rust](https://rustup.rs).

4. Install the tmux plugin manager, then open tmux and press `Ctrl+s`, then `I`:

   ```bash
   git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
   ```

   To update the plugins later, press `Ctrl+s`, then `U`.

## Neovim

The configuration needs Neovim 0.11.3 or later. Ubuntu 26.04 has 0.11.6.

### First run

On Ubuntu, `ubuntup` already did steps 1 and 3.

1. Install Node.js and Ruby, which some language servers need, and open a new terminal:

   ```bash
   mise use --global node ruby
   ```

2. Open `nvim` and wait. It downloads the language servers and the syntax parsers, and the plugins if they are missing. `:Lazy` and `:Mason` show the progress.
3. Install the formatters with `:MasonInstall stylua prettier`.
4. For Ruby projects without a Gemfile, run `gem install rubocop`. For ERB files, run `gem install erb_lint`. Until then, Neovim shows a warning when it opens those files.

### Plugin versions

`lazy-lock.json` records the exact version of each plugin, so every machine gets the same ones.

- **After a `git pull`:** run `:Lazy restore`.
- **To update the plugins:** run `:Lazy update`, check that everything works, and commit `lazy-lock.json`.

`nvim-treesitter` stays on its `master` branch, which no longer gets updates, because the new version needs Neovim 0.12 or later. Move to `main` when all your machines have it.
