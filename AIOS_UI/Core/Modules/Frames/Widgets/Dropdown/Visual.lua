--[[-----------------------------------------------------------------------------
AIOS_UI
File: Core/Modules/Frames/Widgets/Dropdown/Visual.lua

Description:
  Visual helpers for Dropdown widget.

@submodule UI::Frames::Widgets::Dropdown::Visual
@version 0.1.0

@fields
  Apply function
-----------------------------------------------------------------------------]]--

local ADDON_NAME, ns = ...
local Visual = {}

function Visual.Apply(button)
    local arrow = button:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    arrow:SetText("▼")
    arrow:SetPoint("RIGHT", button, "RIGHT", -8, 0)

    button._arrow = arrow

    button:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight")

    function button:SetOpen(open)
        arrow:SetText(open and "▲" or "▼")
    end
end

ns.UI_Dropdown_Visual = Visual
return Visual
