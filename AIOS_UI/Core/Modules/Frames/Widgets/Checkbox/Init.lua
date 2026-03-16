--[[-----------------------------------------------------------------------------
AIOS_UI
File: Core/Modules/Frames/Widgets/Checkbox/Init.lua

Description:
  Optional Checkbox widget service exposure.

@version 0.1.0
-----------------------------------------------------------------------------]]--

local AIOS = _G.AIOS
if not AIOS then return end

local SR = AIOS.ServiceRegistry
if not SR then return end

SR:Define("UI::Frames::Checkbox", "0.1.0", function()
    local UIFrames = SR:Get("UI::Frames")
    return {
        Create = function(parent, opts)
            return UIFrames:CreateCheckbox(parent, opts)
        end
    }
end)
