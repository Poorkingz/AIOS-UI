--[[-----------------------------------------------------------------------------
AIOS_UI
File: Core/Modules/State/Init.lua

Description:
  UI State service initializer.
  Registers the UI::State constructor.

@service UI::State
@version 0.1.0
-----------------------------------------------------------------------------]]--

local ADDON_NAME, ns = ...

local AIOS = _G.AIOS
local SR = AIOS.ServiceRegistry

SR:Define("UI::State", "0.1.0", function()

    local State = ns.UI_State
    if not State then
        return
    end

    return function(initial)
        return State:New(initial)
    end
end)
