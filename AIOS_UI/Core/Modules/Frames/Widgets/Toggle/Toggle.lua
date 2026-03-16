--[[-----------------------------------------------------------------------------
AIOS_UI
File: Core/Modules/Frames/Widgets/Toggle/Toggle.lua

Description:
  Toggle widget primitive.
  A boolean on/off control built on Core::Frames.

@submodule UI::Frames::Widgets::Toggle
@version 0.1.0
-----------------------------------------------------------------------------]]--

local ADDON_NAME, ns = ...
local Toggle = {}

function Toggle:Attach(frames)

    ---------------------------------------------------------------------------
    -- Create
    ---------------------------------------------------------------------------
    ---Create a Toggle widget
    ---@param parent Frame
    ---@param opts table?
    ---@return Button
    function Toggle:Create(parent, opts)
        opts = opts or {}

        local value = opts.value and true or false

        -----------------------------------------------------------------------
        -- Base button (Button baseline)
        -----------------------------------------------------------------------
        local btn = frames:CreateFrame("Button", parent)
        btn:RegisterForClicks("AnyUp")
        btn:SetSize(opts.width or 120, opts.height or 28)

        -----------------------------------------------------------------------
        -- Background
        -----------------------------------------------------------------------
        local bg = btn:CreateTexture(nil, "BACKGROUND")
        bg:SetAllPoints(btn)

        -----------------------------------------------------------------------
        -- Label
        -----------------------------------------------------------------------
        local label = btn:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        label:SetPoint("LEFT", btn, "LEFT", 8, 0)
        label:SetJustifyH("LEFT")
        label:SetText(opts.text or "Toggle")

        -----------------------------------------------------------------------
        -- State
        -----------------------------------------------------------------------
        btn._bg    = bg
        btn._label = label
        btn._value = value

        -----------------------------------------------------------------------
        -- Visual update
        -----------------------------------------------------------------------
        local function Refresh()
            if btn._value then
                bg:SetColorTexture(0.20, 0.60, 0.20, 1) -- ON
            else
                bg:SetColorTexture(0.25, 0.25, 0.25, 1) -- OFF
            end
        end

        Refresh()

        -----------------------------------------------------------------------
        -- Interaction
        -----------------------------------------------------------------------
        btn:SetScript("OnClick", function()
            btn._value = not btn._value
            Refresh()
            if btn._onChange then
                btn._onChange(btn._value)
            end
        end)

        -----------------------------------------------------------------------
        -- Public API
        -----------------------------------------------------------------------
        function btn:SetValue(v)
            btn._value = v and true or false
            Refresh()
        end

        function btn:GetValue()
            return btn._value
        end

        function btn:SetOnValueChanged(fn)
            btn._onChange = fn
        end

        return btn
    end
end

ns.UI_Toggle = Toggle
return Toggle
