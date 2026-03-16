--[[-----------------------------------------------------------------------------
AIOS_UI
File: Core/Modules/Frames/Widgets/Checkbox/Checkbox.lua

Description:
  Checkbox widget primitive.
  Provides a boolean toggle control built on a Button frame.

@submodule UI::Frames::Widgets::Checkbox
@version 0.1.0

@fields
  Attach function -- Attaches CreateCheckbox()
-----------------------------------------------------------------------------]]--

local ADDON_NAME, ns = ...
local Checkbox = {}

function Checkbox:Attach(frames)

    ---Create a checkbox control
    ---@param parent Frame
    ---@param opts table?
    ---@return Button
    function frames:CreateCheckbox(parent, opts)
        opts = opts or {}

        local size = opts.size or 18

        ---------------------------------------------------------------------
        -- Base button
        ---------------------------------------------------------------------
        local box = frames:CreateFrame("Button", parent)
        box:SetSize(size, size)
        box:RegisterForClicks("AnyUp")

        ---------------------------------------------------------------------
        -- Background
        ---------------------------------------------------------------------
        local bg = box:CreateTexture(nil, "BACKGROUND")
        bg:SetAllPoints(box)
        bg:SetColorTexture(0.2, 0.2, 0.2, 0.9)
        box._bg = bg

        ---------------------------------------------------------------------
        -- Check mark
        ---------------------------------------------------------------------
        local check = box:CreateTexture(nil, "ARTWORK")
        check:SetPoint("CENTER")
        check:SetSize(size - 6, size - 6)
        check:SetColorTexture(0.9, 0.9, 0.9, 1)
        check:Hide()
        box._check = check

        ---------------------------------------------------------------------
        -- State
        ---------------------------------------------------------------------
        box._checked = opts.checked == true

        local function UpdateVisual()
            if box._checked then
                check:Show()
            else
                check:Hide()
            end
        end

        UpdateVisual()

        ---------------------------------------------------------------------
        -- Public API
        ---------------------------------------------------------------------
        function box:SetChecked(checked)
            box._checked = checked == true
            UpdateVisual()
        end

        function box:IsChecked()
            return box._checked == true
        end

        function box:Toggle()
            box:SetChecked(not box._checked)
        end

        function box:SetOnChanged(handler)
            box._onChanged = handler
        end

        box:SetScript("OnClick", function()
            box:Toggle()
            if box._onChanged then
                box._onChanged(box, box._checked)
            end
        end)

        return box
    end
end

-- Namespace injection
ns.UI_Checkbox = Checkbox

return Checkbox
