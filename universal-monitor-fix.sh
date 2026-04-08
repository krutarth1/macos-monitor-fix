#!/bin/bash
# universal-monitor-fix.sh - Creates a custom monitor arrangement script for any setup

echo "=== Universal Monitor Arrangement Script Generator ==="
echo ""
echo "This will help you create a script to fix your monitor arrangement."
echo ""

# Check if displayplacer is installed
if ! command -v displayplacer &> /dev/null; then
    echo "Error: displayplacer is not installed."
    echo "Install it with: brew install displayplacer"
    exit 1
fi

echo "Step 1: Detecting your current monitor setup..."
echo ""
displayplacer list | grep -E "Persistent screen id:|Origin:|Resolution:|Hertz:"
echo ""

echo "Step 2: Arrange your monitors the way you want them."
echo "Use System Settings > Displays > Arrange to set them up correctly."
echo ""
read -p "Press ENTER when your monitors are arranged correctly..."

echo ""
echo "Step 3: Capturing your preferred arrangement..."
echo ""

# Get the current configuration
CURRENT_CONFIG=$(displayplacer list | grep "displayplacer" | tail -1)

if [ -z "$CURRENT_CONFIG" ]; then
    echo "Error: Could not detect display configuration."
    exit 1
fi

echo "Your monitor configuration:"
echo "$CURRENT_CONFIG"
echo ""

# Create the fix script
cat > ~/fix-monitors.sh << EOF
#!/bin/bash
# Auto-generated monitor fix script
# Created: $(date)

$CURRENT_CONFIG
EOF

chmod +x ~/fix-monitors.sh

echo "✓ Created ~/fix-monitors.sh"
echo ""

read -p "Do you want to auto-run this on login? (y/n): " AUTO_RUN

if [[ $AUTO_RUN == "y" || $AUTO_RUN == "Y" ]]; then
    # Create LaunchAgent
    cat > ~/Library/LaunchAgents/com.user.fixmonitors.plist << 'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>com.user.fixmonitors</string>
    <key>ProgramArguments</key>
    <array>
        <string>HOMEDIR/fix-monitors.sh</string>
    </array>
    <key>RunAtLoad</key>
    <true/>
</dict>
</plist>
PLIST

    # Replace HOMEDIR with actual home directory
    sed -i '' "s|HOMEDIR|$HOME|g" ~/Library/LaunchAgents/com.user.fixmonitors.plist

    # Unload if already exists, then load
    launchctl unload ~/Library/LaunchAgents/com.user.fixmonitors.plist 2>/dev/null
    launchctl load ~/Library/LaunchAgents/com.user.fixmonitors.plist
    
    echo "✓ Auto-run on login enabled"
else
    echo "Skipped auto-run setup. Run manually with: ~/fix-monitors.sh"
fi

echo ""
echo "=== Setup Complete! ==="
echo ""
echo "To test: Run ~/fix-monitors.sh"
echo "To disable auto-run: launchctl unload ~/Library/LaunchAgents/com.user.fixmonitors.plist"
echo ""
