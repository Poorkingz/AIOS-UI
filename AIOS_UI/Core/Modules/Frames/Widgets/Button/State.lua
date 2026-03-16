--[[-----------------------------------------------------------------------------
AIOS_UI
File: Core/Modules/Frames/Widgets/Button/State.lua

Description:
  Button state bindings.
  Connects UI::State values to button behavior.

@submodule UI::Frames::Widgets::Button::State
@version 0.2.0

@fields
  BindEnabled function -- Binds enabled state
  BindText    function -- Binds label text
  BindBusy    function -- Binds busy/working state
-----------------------------------------------------------------------------]]--

local ADDON_NAME, ns = ...
local StateBinding = {}

function StateBinding:Attach(btn, State)

    ---------------------------------------------------------------------------
    -- Enabled binding
    ---------------------------------------------------------------------------
    function btn:BindEnabled(state)
        state:Bind(function(v)
            if v then
                btn:Enable()
                if btn._bg then
                    btn._bg:SetAlpha(1)
                end
            else
                btn:Disable()
                if btn._bg then
                    btn._bg:SetAlpha(0.4)
                end
            end
        end)
    end

    ---------------------------------------------------------------------------
    -- Text binding
    ---------------------------------------------------------------------------
    function btn:BindText(state)
        state:Bind(function(v)
            if btn._label then
                btn._label:SetText(tostring(v))
            end
        end)
    end

    ---------------------------------------------------------------------------
    -- Busy binding (locks interaction)
    ---------------------------------------------------------------------------
    function btn:BindBusy(state)
        state:Bind(function(v)
            if v then
                btn:Disable()
                btn._busy = true
                if btn._bg then
                    btn._bg:SetColorTexture(0.35, 0.35, 0.35, 1)
                end
            else
                btn._busy = false
                btn:Enable()
                if btn._bg then
                    btn._bg:SetColorTexture(0.15, 0.15, 0.15, 0.9)
                end
            end
        end)
    end

end

ns.UI_Button_State = StateBinding
return StateBinding
