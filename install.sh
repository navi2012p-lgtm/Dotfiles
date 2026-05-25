#!/bin/bash
set -e

# Linux Mint Dotfiles Setup (filtered for your use)
echo "🚀 Installing custom Linux Mint dotfiles!"

sudo apt update
sudo apt install -y git zsh tmux neovim curl wget htop fzf ripgrep bat exa fd-find jq fonts-noto fonts-firacode

# Oh My Zsh & Powerlevel10k
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi
if [ ! -d "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k" ]; then
  git clone --depth=1 https://github.com/romkatv/powerlevel10k.git \
    "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k"
fi

chsh -s "$(which zsh)" 2>/dev/null || sudo chsh -s "$(which zsh)" "$USER"

ln -sf "$PWD/.zshrc" "$HOME/.zshrc"
ln -sf "$PWD/.p10k.zsh" "$HOME/.p10k.zsh"
ln -sf "$PWD/.tmux.conf" "$HOME/.tmux.conf"
mkdir -p "$HOME/.config/nvim"
ln -sf "$PWD/nvim/init.vim" "$HOME/.config/nvim/init.vim"

echo "✅ All done! Please restart your terminal."
