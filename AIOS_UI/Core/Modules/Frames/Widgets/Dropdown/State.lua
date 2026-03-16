--[[-----------------------------------------------------------------------------
AIOS_UI
File: Core/Modules/Frames/Widgets/Dropdown/State.lua

Description:
  Dropdown state management.

@submodule UI::Frames::Widgets::Dropdown::State
@version 0.1.0

@fields
  Create function
-----------------------------------------------------------------------------]]--

local ADDON_NAME, ns = ...
local State = {}

function State.Create(initial)
    local self = {
        value = initial,
        open  = false,
        onChange = nil,
    }

    function self:SetValue(v)
        if self.value ~= v then
            self.value = v
            if self.onChange then
                self.onChange(v)
            end
        end
    end

    function self:GetValue()
        return self.value
    end

    function self:SetOpen(open)
        self.open = open and true or false
    end

    function self:IsOpen()
        return self.open
    end

    function self:SetOnChange(fn)
        self.onChange = fn
    end

    return self
end

ns.UI_Dropdown_State = State
return State
