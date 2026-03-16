--[[-----------------------------------------------------------------------------
AIOS_UI
File: Core/Modules/Frames/Widgets/RadioGroup/Init.lua

Description:
  RadioGroup widget service.
  Exposes the public RadioGroup API.

@service UI::Frames::RadioGroup
@version 0.1.0
-----------------------------------------------------------------------------]]--

local ADDON_NAME, ns = ...

local AIOS = _G.AIOS
local SR = AIOS.ServiceRegistry

SR:Define("UI::Frames::RadioGroup", "0.1.0", function()

    local API = {}

    function API:Create(parent, opts)
        local UIFrames = SR:Get("UI::Frames")
        if not UIFrames then
            return
        end

        local Impl = ns.UI_RadioGroup
        if not Impl then
            return
        end

        -- Lazy attach
        if not Impl._attached then
            Impl:Attach(UIFrames)
            Impl._attached = true
        end

        return Impl:Create(parent, opts)
    end

    return API
end)
