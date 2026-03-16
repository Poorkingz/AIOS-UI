--[[-----------------------------------------------------------------------------
AIOS_UI
File: Core/Modules/Frames/Widgets/Slider/Init.lua

Description:
  Slider widget bridge.
  Attaches Slider widget to UI::Frames.

@submodule UI::Frames::Widgets::Slider::Init
@version 0.1.0
-----------------------------------------------------------------------------]]--

local ADDON_NAME, ns = ...
local AIOS = _G.AIOS
if not AIOS then return end

local SR = AIOS.ServiceRegistry
if not SR then return end

-- We DO NOT assume order — we wait until UI::Frames exists
local function TryAttach()
    local UIFrames = SR:Get("UI::Frames")
    if not UIFrames then return end

    local Slider = ns.UI_Slider
    if not Slider then return end

    -- Attach ONCE
    if not UIFrames.CreateSlider then
        Slider:Attach(UIFrames)
    end

    return true
end

-- Try immediately
if TryAttach() then
    return
end

-- Otherwise wait for AIOS core readiness
local hub = AIOS.SignalHub
if hub and hub.Listen then
    hub:Listen("AIOS_Core_Ready", TryAttach)
end
