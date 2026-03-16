--[[-----------------------------------------------------------------------------
AIOS_UI
File: Core/Modules/Frames/Widgets/Button/Visual.lua

Description:
  Button visual policy.
  Applies default background, label, and hover feedback.

@submodule UI::Frames::Widgets::Button::Visual
@version 0.1.0

@fields
  Apply function  -- Applies visuals to a button instance
-----------------------------------------------------------------------------]]--

local ADDON_NAME, ns = ...
local Visual = {}

function Visual:Apply(btn, text)

    local bg = btn:CreateTexture(nil, "BACKGROUND")
    bg:SetAllPoints()
    bg:SetColorTexture(0.15, 0.15, 0.15, 0.9)

    local label = btn:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    label:SetPoint("CENTER")
    label:SetText(text or "Button")

    btn._bg = bg
    btn._label = label

    btn:SetScript("OnEnter", function()
        bg:SetColorTexture(0.25, 0.25, 0.25, 1)
    end)

    btn:SetScript("OnLeave", function()
        bg:SetColorTexture(0.15, 0.15, 0.15, 0.9)
    end)

end

ns.UI_Button_Visual = Visual
return Visual
