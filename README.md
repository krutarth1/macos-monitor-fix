# macOS Monitor Arrangement Fix

Automatically fix monitor positions on macOS when they randomly reverse or swap.

## What This Does

- Captures your preferred monitor arrangement
- Creates a script to restore that arrangement anytime
- Optionally runs automatically on login
- Works with any monitor brand/model

## Quick Start (For Your Friend)

### Step 1: Install Requirements

Copy and paste this into Terminal:

```bash
curl -o ~/install-monitor-fix.sh https://raw.githubusercontent.com/YOUR_USERNAME/monitor-fix/main/install-monitor-fix.sh
chmod +x ~/install-monitor-fix.sh
~/install-monitor-fix.sh
```

Or manually install:
```bash
brew install displayplacer
```

### Step 2: Set Up Your Monitors

1. Arrange your monitors the way you want them:
   - Go to **System Settings → Displays**
   - Click **Arrange**
   - Drag the monitor rectangles to match your physical setup
   - Set which one should be the main display

2. Download and run the generator:

```bash
curl -o ~/universal-monitor-fix.sh https://raw.githubusercontent.com/YOUR_USERNAME/monitor-fix/main/universal-monitor-fix.sh
chmod +x ~/universal-monitor-fix.sh
~/universal-monitor-fix.sh
```

3. Follow the prompts:
   - It will detect your monitors
   - Press ENTER when monitors are arranged correctly
   - Choose whether to auto-run on login (recommended: yes)

### Step 3: Done!

Your monitors will now:
- ✓ Stay in the correct arrangement
- ✓ Auto-fix on login (if you chose that option)
- ✓ Can be manually fixed anytime with `~/fix-monitors.sh`

## Manual Setup (Without Internet)

If you can't download the scripts, here's the manual process:

1. Install displayplacer:
   ```bash
   brew install displayplacer
   ```

2. Arrange your monitors correctly in System Settings

3. Capture the configuration:
   ```bash
   displayplacer list
   ```

4. Look for the line starting with `displayplacer "id:...` near the bottom of the output

5. Create your fix script:
   ```bash
   nano ~/fix-monitors.sh
   ```
   
6. Paste in:
   ```bash
   #!/bin/bash
   # Paste the displayplacer command from step 4 here
   ```

7. Make it executable:
   ```bash
   chmod +x ~/fix-monitors.sh
   ```

8. Test it:
   ```bash
   ~/fix-monitors.sh
   ```

## Troubleshooting

**Monitors still reversing?**
- Run `~/fix-monitors.sh` manually
- Check that displayplacer is installed: `which displayplacer`

**Want to change the arrangement?**
- Just run `~/universal-monitor-fix.sh` again

**Want to disable auto-run?**
```bash
launchctl unload ~/Library/LaunchAgents/com.user.fixmonitors.plist
```

**Want to remove completely?**
```bash
rm ~/fix-monitors.sh
rm ~/Library/LaunchAgents/com.user.fixmonitors.plist
launchctl remove com.user.fixmonitors
```

## How It Works

1. **displayplacer** - A command-line tool that can read and set monitor arrangements
2. The script captures your exact monitor setup (IDs, positions, resolutions)
3. A Launch Agent runs the fix automatically when you log in
4. Your monitors stay in the correct position every time

## Credits

Built using [displayplacer](https://github.com/jakehilborn/displayplacer) by Jake Hilborn
