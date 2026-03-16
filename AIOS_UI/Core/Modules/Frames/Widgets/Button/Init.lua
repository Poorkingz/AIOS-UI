--[[-----------------------------------------------------------------------------
AIOS_UI
File: Core/Modules/Frames/Widgets/Button/Init.lua

Description:
  Button widget service.
  Exposes the public Button API.

@service UI::Frames::Button
@version 0.1.0
-----------------------------------------------------------------------------]]--

local ADDON_NAME, ns = ...

local AIOS = _G.AIOS
local SR = AIOS.ServiceRegistry

SR:Define("UI::Frames::Button", "0.1.0", function()

    local UIFrames = SR:Get("UI::Frames")
    if not UIFrames then
        return
    end

    local ButtonImpl = ns.UI_Button
    if not ButtonImpl then
        return
    end

    ---------------------------------------------------------------------------
    -- Attach implementation to frames (defines Button:Create)
    ---------------------------------------------------------------------------
    ButtonImpl:Attach(UIFrames)

    ---------------------------------------------------------------------------
    -- Public API (DO NOT cache Create!)
    ---------------------------------------------------------------------------
    local API = {}

    function API:Create(parent, opts)
        return ButtonImpl:Create(parent, opts)
    end

    return API
end)
