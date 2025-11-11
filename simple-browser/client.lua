local web, webContent = nil
local toggle = false
-- Default window dimensions
local DEFAULT_WIDTH = 1000
local DEFAULT_HEIGHT = 600
-- Offset to move window to the right
local HORIZONTAL_OFFSET = 50

function toggleBrowser(bool)
    if bool then 
        -- Create browser window with default dimensions
        web = guiCreateBrowser(0, 0, 1, 1, true, false, false)
        webContent = guiGetBrowser(web)
        
        if webContent then
            -- Set default size and position (moved to the right)
            local screenWidth, screenHeight = guiGetScreenSize()
            local x = (screenWidth - DEFAULT_WIDTH) / 2 + HORIZONTAL_OFFSET
            local y = (screenHeight - DEFAULT_HEIGHT) / 2
            
            guiSetPosition(web, x, y, false)
            guiSetSize(web, DEFAULT_WIDTH, DEFAULT_HEIGHT, false)
            
            outputChatBox("Browser created with default size " .. DEFAULT_WIDTH .. "x" .. DEFAULT_HEIGHT .. " at position: " .. x .. ", " .. y)

            addEventHandler("onClientBrowserCreated", web, function () 
                loadBrowserURL(source, "http://mta/local/html/index.html")
                outputChatBox("Browser URL loaded")
            end)

            addEventHandler("onClientBrowserDocumentReady", web, function () 
                outputChatBox("Browser document ready")
            end)
        else
            outputChatBox("Failed to create browser content")
        end
    else
        if isElement(web) then 
            destroyElement(web)
            outputChatBox("Browser destroyed")
            web, webContent = nil
        end
    end
end

-- Command to toggle the browser
function toggleBrowserCommand(commandName, key)
    toggle = not toggle 
    toggleBrowser(toggle)
    
    -- Show/hide cursor based on browser state
    if toggle then
        showCursor(true)
        outputChatBox("Simple Browser enabled - Cursor shown")
    else
        showCursor(false)
        outputChatBox("Simple Browser disabled - Cursor hidden")
    end
end

-- Bind L key to toggle browser
bindKey("l", "down", function() 
    toggle = not toggle 
    toggleBrowser(toggle)
    
    -- Show/hide cursor based on browser state
    if toggle then
        showCursor(true)
        outputChatBox("Simple Browser enabled - Cursor shown")
    else
        showCursor(false)
        outputChatBox("Simple Browser disabled - Cursor hidden")
    end
end)

-- Add event handler for closing browser from HTML
addEvent("closeBrowser", true)
addEventHandler("closeBrowser", root, function()
    toggle = false
    toggleBrowser(false)
    showCursor(false)
    outputChatBox("Simple Browser disabled - Cursor hidden")
end)

-- Add the command
addCommandHandler("togglebrowser", toggleBrowserCommand)

addEventHandler("onClientResourceStart", resourceRoot, function () 
    -- Hide cursor by default when resource starts
    showCursor(false)
    outputChatBox("Simple Browser resource started with default size " .. DEFAULT_WIDTH .. "x" .. DEFAULT_HEIGHT)
end)

addEventHandler("onClientResourceStop", resourceRoot, function () 
    toggleBrowser(false)
    -- Ensure cursor is hidden when resource stops
    showCursor(false)
    outputChatBox("Simple Browser resource stopped")
end)