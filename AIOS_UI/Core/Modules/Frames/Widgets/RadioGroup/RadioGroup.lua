--[[-----------------------------------------------------------------------------
AIOS_UI
File: Core/Modules/Frames/Widgets/RadioGroup/RadioGroup.lua

Description:
  RadioGroup widget primitive.
  Manages a set of mutually-exclusive Toggle buttons.

@submodule UI::Frames::Widgets::RadioGroup
@version 0.1.0
-----------------------------------------------------------------------------]]--

local ADDON_NAME, ns = ...
local RadioGroup = {}

function RadioGroup:Attach(frames)

    ---------------------------------------------------------------------------
    -- Create
    ---------------------------------------------------------------------------
    ---Create a RadioGroup
    ---@param parent Frame
    ---@param opts table?
    ---@return Frame
    function RadioGroup:Create(parent, opts)
        opts = opts or {}
        local items = opts.items or {}

        local group = frames:CreateFrame("Frame", parent)
        group:SetSize(opts.width or 260, 1)

        group._value  = opts.value
        group._items  = {}
        group._onChange = nil

        -----------------------------------------------------------------------
        -- Helpers
        -----------------------------------------------------------------------
        local function Select(value)
            group._value = value

            for _, btn in ipairs(group._items) do
                btn:SetValue(btn._radioValue == value)
            end

            if group._onChange then
                group._onChange(value)
            end
        end

        -----------------------------------------------------------------------
        -- Build toggles
        -----------------------------------------------------------------------
        local Toggle = ns.UI_Toggle
        if not Toggle then
            return group
        end

        local anchor
        for i, item in ipairs(items) do
            local toggle = Toggle:Create(group, {
                text  = item.text,
                value = item.value == group._value,
                width = opts.width or 260,
            })

            toggle._radioValue = item.value

            toggle:SetOnValueChanged(function()
                Select(toggle._radioValue)
            end)

            if anchor then
                toggle:SetPoint("TOPLEFT", anchor, "BOTTOMLEFT", 0, -8)
            else
                toggle:SetPoint("TOPLEFT", group, "TOPLEFT", 0, 0)
            end

            anchor = toggle
            table.insert(group._items, toggle)
        end

        -----------------------------------------------------------------------
        -- Public API
        -----------------------------------------------------------------------
        function group:SetValue(v)
            Select(v)
        end

        function group:GetValue()
            return group._value
        end

        function group:SetOnValueChanged(fn)
            group._onChange = fn
        end

        return group
    end
end

ns.UI_RadioGroup = RadioGroup
return RadioGroup
