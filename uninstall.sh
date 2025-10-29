#!/bin/bash

read -p "Do you want to remove rapapa? [Y/n]: " -n 1 -r
echo

if [[ $REPLY =~ ^[Yy]$ ]] || [[ -z $REPLY ]]; then
    rm -f ~/.local/bin/rapapa
    rm -f /usr/local/bin/rapapa
    echo "Rapapa removed!"
else
    echo "Exit..."
    exit 1
fi

if [ -n "$BASH_VERSION" ]; then
    SHELL_RC="$HOME/.bashrc"
elif [ -n "$ZSH_VERSION" ]; then
    SHELL_RC="$HOME/.zshrc"
else
    SHELL_RC="$HOME/.bashrc"
fi

if [ -f "$SHELL_RC" ]; then
    sed -i '/export PATH="\$HOME\/.local\/bin:\$PATH"/d' "$SHELL_RC"
fi
