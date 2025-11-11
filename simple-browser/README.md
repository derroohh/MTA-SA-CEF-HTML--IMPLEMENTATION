# Simple Browser Resource for MTA:SA

This is a base resource for implementing HTML/CSS/JS in MTA:SA using the CEF (Chromium Embedded Framework).

## Features
- Creates a browser window with customizable dimensions (default: 1000x600px)
- Window is positioned slightly to the right of center (50px offset)
- Toggle the browser window with the 'L' key or `/togglebrowser` command
- Close the browser window with the 'Close Browser' button
- Clean resource management with proper cleanup

## File Structure
```
simple-browser/
├── meta.xml              # Resource metadata
├── client.lua            # Client-side script for browser management
├── README.md             # This file
└── html/
    ├── index.html        # Main HTML file
    ├── style.css         # CSS styling
    └── script.js         # JavaScript functionality
```

## How It Works

### Lua Script (client.lua)
- Creates a browser window using `guiCreateBrowser()`
- Sets window size and position
- Loads the local HTML file
- Handles key binding (L key) and command (/togglebrowser)
- Manages resource lifecycle

### HTML/CSS/JS
- Standard web technologies for UI design
- Communicates with Lua through MTA events
- Responsive design that fills the browser window

## Customization

### Window Size
Modify the constants in `client.lua`:
```lua
local DEFAULT_WIDTH = 1000
local DEFAULT_HEIGHT = 600
```

### Window Position
Adjust the horizontal offset in `client.lua`:
```lua
local HORIZONTAL_OFFSET = 50
```

### Toggle Key
Change the key binding in `client.lua`:
```lua
bindKey("l", "down", function() 
    -- Change "l" to your preferred key
end)
```

## Usage
1. Start the resource in MTA:SA
2. Press 'L' to toggle the browser window
3. Use `/togglebrowser` command as an alternative
4. Click 'Close Browser' button to close the window

## MTA:SA CEF Implementation Details

### Browser Creation
```lua
web = guiCreateBrowser(0, 0, 1, 1, true, false, false)
```
Parameters:
- Initial position (0, 0)
- Initial size (1, 1) - relative sizing
- Transparency enabled (true)
- Not relative sizing (false)
- Not local (false)

### Loading Local Files
```lua
loadBrowserURL(source, "http://mta/local/html/index.html")
```
The `http://mta/local/` protocol is used to access files declared in meta.xml.

### Resource Declaration
All files accessed by the browser must be declared in `meta.xml`:
```xml
<file src="html/index.html" />
<file src="html/style.css" />
<file src="html/script.js" />
```

## Best Practices
1. Always declare HTML/CSS/JS files in meta.xml
2. Use relative paths in HTML for local resources
3. Handle resource start/stop events properly
4. Clean up browser elements when stopping the resource
5. Provide user feedback through chat messages
6. Manage cursor visibility appropriately