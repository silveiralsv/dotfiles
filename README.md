# Dotfiles - Oscura Development Environment

My personal development environment configuration files featuring the Oscura Midnight theme across all tools.

## Features

- **Alacritty**: GPU-accelerated terminal with custom Oscura Midnight theme
- **tmux**: Terminal multiplexer with TPM plugin management and Oscura colors
- **zsh**: oh-my-zsh with syntax highlighting, autosuggestions, and modern CLI tools
- **LazyVim**: Neovim distribution with custom plugins and LSP configurations
- **Starship**: Fast, customizable shell prompt with Oscura Midnight theme

## Preview

All tools share a consistent Oscura Midnight color palette:
- Background: `#0B0B0F` (deep midnight)
- Foreground: `#E6E6E6` (soft white)
- Accents: Teal `#4EBE96`, Blue `#479FFA`, Yellow `#E6E7A3`, Peach `#F9B98C`

## Quick Start

### 1. Clone the Repository

```bash
git clone https://github.com/silveiralsv/dotfiles.git ~/dotfiles
```

### 2. Backup Your Existing Configs (Important!)

```bash
# Create backup directory
mkdir -p ~/.dotfiles-backup-$(date +%Y%m%d)

# Backup existing configs
cp -r ~/.config/alacritty ~/.dotfiles-backup-$(date +%Y%m%d)/ 2>/dev/null || true
cp -r ~/.config/nvim ~/.dotfiles-backup-$(date +%Y%m%d)/ 2>/dev/null || true
cp ~/.config/starship.toml ~/.dotfiles-backup-$(date +%Y%m%d)/ 2>/dev/null || true
cp ~/.tmux.conf ~/.dotfiles-backup-$(date +%Y%m%d)/ 2>/dev/null || true
cp ~/.zshrc ~/.dotfiles-backup-$(date +%Y%m%d)/ 2>/dev/null || true
```

### 3. Create Symlinks

```bash
# Create .config directory if it doesn't exist
mkdir -p ~/.config

# Symlink Alacritty
ln -sf ~/dotfiles/config/alacritty ~/.config/alacritty

# Symlink LazyVim
ln -sf ~/dotfiles/config/nvim ~/.config/nvim

# Symlink Starship
ln -sf ~/dotfiles/config/starship.toml ~/.config/starship.toml

# Symlink tmux
ln -sf ~/dotfiles/config/tmux/tmux.conf ~/.tmux.conf

# Symlink zsh
ln -sf ~/dotfiles/home/.zshrc ~/.zshrc
```

### 4. Reload Your Shell

```bash
source ~/.zshrc
```

## Dependencies

### Required

Install via [Homebrew](https://brew.sh):

```bash
# Core tools
brew install tmux neovim starship git zsh

# Modern CLI replacements
brew install eza zoxide

# Optional but recommended
brew install --cask alacritty
```

### Shell Setup

**oh-my-zsh** (required for zsh configuration):
```bash
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
```

**zsh plugins**:
```bash
# zsh-syntax-highlighting
git clone https://github.com/zsh-users/zsh-syntax-highlighting.git \
  ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting

# zsh-autosuggestions
git clone https://github.com/zsh-users/zsh-autosuggestions \
  ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions
```

### tmux Plugin Manager

```bash
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
```

After installing, open tmux and press `prefix + I` (capital i) to install plugins.

### Neovim Setup

LazyVim will automatically install plugins on first launch:

```bash
nvim
```

Wait for all plugins to install. You may need to restart Neovim once.

### Optional: Node.js (for LSP servers)

```bash
# Install nvm
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash

# Install Node.js
nvm install node
nvm use node

# Install pnpm (optional)
npm install -g pnpm
```

## Configuration Details

### Alacritty

- **Location**: `config/alacritty/alacritty.toml`
- **Theme**: Custom Oscura Midnight colors
- **Font**: JetBrainsMono Nerd Font (install separately)
- **Features**: GPU acceleration, scrollback, vi mode keybindings

Install JetBrainsMono Nerd Font:
```bash
brew install --cask font-jetbrains-mono-nerd-font
```

### tmux

- **Location**: `config/tmux/tmux.conf`
- **Theme**: Oscura Midnight colors
- **Plugins**: TPM, tmux-sensible, tmux-yank, vim-tmux-navigator
- **Prefix**: `Ctrl + Space`
- **Features**: Mouse support, vi mode, clipboard integration

### zsh

- **Location**: `home/.zshrc`
- **Framework**: oh-my-zsh
- **Plugins**: git, zsh-syntax-highlighting, zsh-autosuggestions
- **Tools**: eza (ls replacement), zoxide (smart cd)
- **Prompt**: Starship (not oh-my-zsh themes)
- **Features**: Command history, auto-completion, syntax highlighting

### LazyVim

- **Location**: `config/nvim/`
- **Base**: LazyVim starter configuration
- **Custom Plugins**:
  - diffview.nvim (Git diff viewer)
  - lazygit.nvim (Git TUI integration)
  - vim-tmux-navigator (seamless tmux/vim navigation)
  - Various LSP/language plugins
- **Features**: Auto-completion, LSP, formatters, linters, Git integration

### Starship

- **Location**: `config/starship.toml`
- **Theme**: Custom Oscura Midnight
- **Features**: Fast prompt, Git status, language versions, command duration

## File Structure

```
dotfiles/
├── README.md                          # This file
├── .gitignore                         # Git ignore rules
│
├── config/                            # XDG config files (~/.config/)
│   ├── alacritty/
│   │   └── alacritty.toml
│   ├── nvim/                          # LazyVim configuration
│   │   ├── init.lua
│   │   ├── lazy-lock.json            # Plugin version locks
│   │   ├── lazyvim.json
│   │   └── lua/
│   │       ├── config/
│   │       └── plugins/
│   ├── starship.toml
│   └── tmux/
│       └── tmux.conf
│
└── home/                              # Home directory dotfiles
    └── .zshrc
```

## Customization

Since these are symlinks, any changes you make to files in `~/dotfiles/` will immediately affect your environment. This makes it easy to:

1. **Edit configs**: Edit files in `~/dotfiles/` and commit changes
2. **Try changes**: Changes take effect immediately via symlinks
3. **Version control**: Use Git to track and revert changes
4. **Sync across machines**: Pull latest changes on other machines

## Troubleshooting

### zsh Plugins Not Working

Make sure oh-my-zsh is installed and plugins are cloned:
```bash
ls ~/.oh-my-zsh/custom/plugins/
```

You should see `zsh-syntax-highlighting` and `zsh-autosuggestions`.

### tmux Colors Look Wrong

Make sure your terminal supports true color. In Alacritty, this is already configured.

### Neovim Plugins Not Loading

Run `:Lazy` in Neovim and press `U` to update all plugins, or `I` to install missing ones.

### Starship Not Showing

Make sure Starship is initialized in `.zshrc` and installed:
```bash
which starship
```

### Symlinks Breaking

If you move the dotfiles directory, symlinks will break. Either:
1. Update symlinks to point to the new location
2. Keep dotfiles in `~/dotfiles` (recommended)

## Updating

To get the latest changes:

```bash
cd ~/dotfiles
git pull
```

Changes will take effect immediately due to symlinks.

## What's Not Included

- `.gitconfig` - Contains personal information (email, name)
- oh-my-zsh directory - Installed separately
- tmux plugins - Managed by TPM
- Neovim plugins - Managed by lazy.nvim
- Font files - Install via Homebrew

## Credits

- Theme inspired by [Oscura](https://marketplace.cursorapi.com/items/?itemName=Fey.oscura) by Fey
- Built with [LazyVim](https://www.lazyvim.org/)
- Shell framework: [oh-my-zsh](https://ohmyz.sh/)
- Prompt: [Starship](https://starship.rs/)

## License

MIT - Feel free to use and modify for your own setup!
