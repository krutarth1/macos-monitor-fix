#!/bin/bash
# install-monitor-fix.sh - One-command installer for monitor arrangement fix

echo "=== Monitor Fix Installer ==="
echo ""

# Check for Homebrew
if ! command -v brew &> /dev/null; then
    echo "Homebrew not found. Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    
    # Add Homebrew to PATH for this session
    if [[ $(uname -m) == 'arm64' ]]; then
        eval "$(/opt/homebrew/bin/brew shellenv)"
    else
        eval "$(/usr/local/bin/brew shellenv)"
    fi
else
    echo "✓ Homebrew already installed"
fi

# Install displayplacer
if ! command -v displayplacer &> /dev/null; then
    echo "Installing displayplacer..."
    brew install displayplacer
else
    echo "✓ displayplacer already installed"
fi

echo ""
echo "Installation complete!"
echo ""
echo "Next steps:"
echo "1. Arrange your monitors the way you want them in System Settings"
echo "2. Run the generator script to capture your setup"
echo ""
