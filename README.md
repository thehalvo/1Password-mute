# 1Password 7 Subscription Nag Popup Blocker (Hammerspoon)

Block, disable, and automatically close the annoying "Welcome to 1Password" subscription popup in 1Password 7 for macOS.

## The Problem

After purchasing 1Password 7 with a standalone license, the app repeatedly shows a subscription nag popup trying to upsell you to a 1Password membership. This popup:

- Appears on launch and periodically during use
- Has the title "Welcome to 1Password" or sometimes an empty title
- Contains text like "Already have a membership?" in the footer
- Cannot be permanently dismissed through normal settings
- Is frustrating for users who already paid for a standalone license

## The Solution

Use [Hammerspoon](https://www.hammerspoon.org/) to automatically detect and close the popup window.

### Prerequisites

1. Install Hammerspoon: https://www.hammerspoon.org/
2. Grant Hammerspoon Accessibility permissions in System Preferences → Security & Privacy → Privacy → Accessibility

### Installation

Add the following to your `~/.hammerspoon/init.lua` file:

```lua
-- Block 1Password 7 subscription nag popup
-- https://github.com/YOUR_USERNAME/1password7-nag-blocker
hs.window.filter.new('1Password 7')
  :subscribe(hs.window.filter.windowCreated, function(window)
    hs.timer.doAfter(0.2, function()
      if not window then return end
      local title = window:title()
      if title == "" or title == "1Password 7" then
        local size = window:size()
        -- Size check prevents closing the main 1Password window
        if size.w < 800 and size.h < 600 then
          window:close()
          hs.notify.show("1Password Nag Blocked", "", "Closed subscription popup")
        end
      end
    end)
  end)
```

Then reload your Hammerspoon config:
- Click the Hammerspoon menubar icon → Reload Config, or
- Press `Cmd + Shift + R` if you have that hotkey configured

### How It Works

1. Monitors for new windows from the "1Password 7" application
2. Waits 200ms for the window to fully render
3. Checks if the window title is empty or "1Password 7" (the nag popup's title)
4. Verifies the window is smaller than 800x600 pixels (to avoid closing the main app window)
5. Closes the popup and shows a notification

### Customization

If the popup still appears, you may need to adjust the size threshold. Check the popup's actual dimensions:

```lua
-- Debug: print window info for all 1Password 7 windows
hs.window.filter.new('1Password 7')
  :subscribe(hs.window.filter.windowCreated, function(window)
    hs.timer.doAfter(0.2, function()
      if window then
        local size = window:size()
        local title = window:title()
        print(string.format("1Password window - Title: '%s', Size: %dx%d", title, size.w, size.h))
      end
    end)
  end)
```

Open the Hammerspoon console (click menubar → Console) to see the output.

## What Didn't Work

For future reference, these approaches were attempted but **did not work**:

### Searching by window title "Welcome to 1Password"
```lua
-- DOES NOT WORK - the popup doesn't use this as the window title
if window:title():find("Welcome to 1Password") then
```

### Using hs.axuielement to search for "Already have a membership?" text
```lua
-- DOES NOT WORK - elementSearch didn't find the text in UI elements
local axWindow = hs.axuielement.windowElement(window)
axWindow:elementSearch(...)
```

The working solution uses window size detection instead of content matching.

## Tested On

- macOS Sonoma 14.x
- macOS Ventura 13.x
- 1Password 7.10.x
- Hammerspoon 0.9.100+

## Contributing

If you find improvements or this stops working with a 1Password update, please open an issue or PR.

## License

MIT License - See [LICENSE](LICENSE) file.

---

**Keywords for searchability:** 1Password 7 popup won't go away, 1Password 7 subscription popup disable, 1Password 7 nag screen, 1Password 7 membership popup block, 1Password 7 Welcome popup annoying, 1Password 7 standalone license popup, how to stop 1Password 7 asking for subscription, 1Password 7 popup keeps appearing, disable 1Password 7 upsell, 1Password 7 subscription prompt remove