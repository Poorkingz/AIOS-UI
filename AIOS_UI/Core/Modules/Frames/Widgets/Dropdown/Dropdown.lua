--[[-----------------------------------------------------------------------------
AIOS_UI
File: Core/Modules/Frames/Widgets/Dropdown/Dropdown.lua

Description:
  Dropdown widget primitive.
  Implements CreateDropdown via Attach(UIFrames).

@submodule UI::Frames::Widgets::Dropdown
@version 0.1.0
-----------------------------------------------------------------------------]]--

local ADDON_NAME, ns = ...
local Dropdown = {}

function Dropdown:Attach(frames)

    ---------------------------------------------------------------------------
    -- Create
    ---------------------------------------------------------------------------
    ---Create a Dropdown widget
    ---@param parent Frame
    ---@param opts table?
    ---@return Button
    function Dropdown:Create(parent, opts)
        opts = opts or {}

        local items = opts.items or opts.values or {}
        local value = opts.value or opts.default

        -----------------------------------------------------------------------
        -- Base button (SAME AS BUTTON PATTERN)
        -----------------------------------------------------------------------
        local btn = frames:CreateFrame("Button", parent)
        btn:RegisterForClicks("AnyUp")
        btn:SetSize(opts.width or 200, 24)

        -----------------------------------------------------------------------
        -- Background
        -----------------------------------------------------------------------
        local bg = btn:CreateTexture(nil, "BACKGROUND")
        bg:SetAllPoints(btn)
        bg:SetColorTexture(0.20, 0.20, 0.20, 1)

        -----------------------------------------------------------------------
        -- Label
        -----------------------------------------------------------------------
        local label = btn:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        label:SetPoint("LEFT", btn, "LEFT", 8, 0)
        label:SetJustifyH("LEFT")

        -----------------------------------------------------------------------
        -- Arrow
        -----------------------------------------------------------------------
        local arrow = btn:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        arrow:SetPoint("RIGHT", btn, "RIGHT", -8, 0)
        arrow:SetText("▼")

        -----------------------------------------------------------------------
        -- State
        -----------------------------------------------------------------------
        btn._bg    = bg
        btn._label = label
        btn._arrow = arrow
        btn._open  = false
        btn._value = value

        -----------------------------------------------------------------------
        -- Panel
        -----------------------------------------------------------------------
        local panel = frames:CreateFrame("Frame", UIParent)
        panel:SetSize(opts.width or 200, 1)
        panel:SetFrameStrata("DIALOG")

        local pbg = panel:CreateTexture(nil, "BACKGROUND")
        pbg:SetAllPoints(panel)
        pbg:SetColorTexture(0.15, 0.15, 0.15, 1)

        panel:Hide()

        -----------------------------------------------------------------------
        -- Helpers
        -----------------------------------------------------------------------
        local function RefreshLabel()
            for _, item in ipairs(items) do
                if item.value == btn._value then
                    label:SetText(item.text)
                    return
                end
            end
            label:SetText("")
        end

        local function Close()
            btn._open = false
            arrow:SetText("▼")
            panel:Hide()
        end

        local function Open()
            btn._open = true
            arrow:SetText("▲")
            panel:SetPoint("TOPLEFT", btn, "BOTTOMLEFT", 0, -2)
            panel:Show()
        end

        -----------------------------------------------------------------------
        -- Build items
        -----------------------------------------------------------------------
        local y = -8
        for _, item in ipairs(items) do
            local b = frames:CreateFrame("Button", panel)
            b:SetSize((opts.width or 200) - 16, 22)
            b:SetPoint("TOPLEFT", panel, "TOPLEFT", 8, y)

            local t = b:CreateFontString(nil, "OVERLAY", "GameFontNormal")
            t:SetPoint("LEFT", b, "LEFT", 6, 0)
            t:SetText(item.text)

            b:SetScript("OnClick", function()
                btn._value = item.value
                RefreshLabel()
                Close()
                if btn._onChange then
                    btn._onChange(item.value)
                end
            end)

            y = y - 24
        end

        panel:SetHeight(#items * 24 + 16)
        RefreshLabel()

        -----------------------------------------------------------------------
        -- Interaction
        -----------------------------------------------------------------------
        btn:SetScript("OnClick", function()
            if btn._open then
                Close()
            else
                Open()
            end
        end)

        -----------------------------------------------------------------------
        -- Public API
        -----------------------------------------------------------------------
        function btn:SetOnValueChanged(fn)
            btn._onChange = fn
        end

        return btn
    end
end

ns.UI_Dropdown = Dropdown
return Dropdown
