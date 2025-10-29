#!/bin/bash

if [ ! -f "rapapa.sh" ]; then
    echo -e "Error: file rapapa.sh does not exist!"
    exit 1
fi

if [ ! -x "rapapa.sh" ]; then
    echo -e "Adding rules to run"
    chmod +x rapapa.sh

fi

SCRIPT_DIR="$HOME/.local/bin"
mkdir -p "$SCRIPT_DIR"

echo -e "Coping script in $SCRIPT_DIR..."
cp rapapa.sh "$SCRIPT_DIR/rapapa"

if [[ ":$PATH:" != *":$HOME/.local/bin:"* ]]; then
    echo -e "Adding in PATH..."

    SHELL_RC=""
    if [ -n "$BASH_VERSION" ]; then
        SHELL_RC="$HOME/.bashrc"
    elif [ -n "$ZSH_VERSION" ]; then
        SHELL_RC="$HOME/.zshrc"
    else
        SHELL_RC="$HOME/.bashrc"
    fi

    echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$SHELL_RC"
    echo -e "Added in $SHELL_RC"
fi

echo -e "SUCCESSFULL!!!"
