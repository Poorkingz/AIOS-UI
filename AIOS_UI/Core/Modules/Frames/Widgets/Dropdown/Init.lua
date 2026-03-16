--[[-----------------------------------------------------------------------------
AIOS_UI
File: Core/Modules/Frames/Widgets/Dropdown/Init.lua

Description:
  Dropdown widget service.
  Exposes the public Dropdown API.

@service UI::Frames::Dropdown
@version 0.1.0
-----------------------------------------------------------------------------]]--

local ADDON_NAME, ns = ...

local AIOS = _G.AIOS
local SR = AIOS.ServiceRegistry

SR:Define("UI::Frames::Dropdown", "0.1.0", function()

    -- DO NOT early-return here
    local API = {}

    function API:Create(parent, opts)
        local UIFrames = SR:Get("UI::Frames")
        if not UIFrames then
            return
        end

        local Impl = ns.UI_Dropdown
        if not Impl then
            return
        end

        -- Attach ONCE, lazily
        if not Impl._attached then
            Impl:Attach(UIFrames)
            Impl._attached = true
        end

        return Impl:Create(parent, opts)
    end

    return API
end)
