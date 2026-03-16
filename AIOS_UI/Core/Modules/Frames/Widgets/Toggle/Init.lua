--[[-----------------------------------------------------------------------------
AIOS_UI
File: Core/Modules/Frames/Widgets/Toggle/Init.lua

Description:
  Toggle widget service.
  Exposes the public Toggle API.

@service UI::Frames::Toggle
@version 0.1.0
-----------------------------------------------------------------------------]]--

local ADDON_NAME, ns = ...

local AIOS = _G.AIOS
local SR = AIOS.ServiceRegistry

SR:Define("UI::Frames::Toggle", "0.1.0", function()

    -- NEVER early-return here
    local API = {}

    function API:Create(parent, opts)
        local UIFrames = SR:Get("UI::Frames")
        if not UIFrames then
            return
        end

        local Impl = ns.UI_Toggle
        if not Impl then
            return
        end

        -- Lazy attach (same as Dropdown fix)
        if not Impl._attached then
            Impl:Attach(UIFrames)
            Impl._attached = true
        end

        return Impl:Create(parent, opts)
    end

    return API
end)
