-- 1Password 7 Subscription Nag Popup Blocker
-- https://github.com/YOUR_USERNAME/1password7-nag-blocker
--
-- Automatically closes the "Welcome to 1Password" subscription popup
-- that appears in 1Password 7 for standalone license holders.
--
-- Installation:
--   1. Install Hammerspoon (https://www.hammerspoon.org/)
--   2. Grant Accessibility permissions to Hammerspoon
--   3. Add this to your ~/.hammerspoon/init.lua or require this file
--   4. Reload Hammerspoon config
--
-- MIT License

hs.window.filter.new('1Password 7')
  :subscribe(hs.window.filter.windowCreated, function(window)
    hs.timer.doAfter(0.2, function()
      if not window then return end
      
      local title = window:title()
      
      -- The nag popup typically has an empty title or "1Password 7"
      if title == "" or title == "1Password 7" then
        local size = window:size()
        
        -- Size check prevents closing the main 1Password window
        -- Adjust these values if needed for your setup
        if size.w < 800 and size.h < 600 then
          window:close()
          hs.notify.show("1Password Nag Blocked", "", "Closed subscription popup")
        end
      end
    end)
  end)
