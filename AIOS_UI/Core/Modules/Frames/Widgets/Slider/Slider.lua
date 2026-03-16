--[[-----------------------------------------------------------------------------
AIOS_UI
File: Core/Modules/Frames/Widgets/Slider/Slider.lua

Description:
  Slider widget primitive.
  Provides numeric range input built on WoW Slider.

@submodule UI::Frames::Widgets::Slider
@version 0.1.1

@fields
  Attach function -- Attaches CreateSlider()
-----------------------------------------------------------------------------]]--

local ADDON_NAME, ns = ...
local Slider = {}

function Slider:Attach(frames)

    ---Create a slider control
    ---@param parent Frame
    ---@param opts table?
    ---@return Slider
    function frames:CreateSlider(parent, opts)
        opts = opts or {}

        local slider = frames:CreateFrame("Slider", parent)
        slider:SetOrientation(opts.orientation or "HORIZONTAL")
        slider:SetMinMaxValues(opts.min or 0, opts.max or 100)
        slider:SetValue(opts.value or opts.min or 0)
        slider:SetValueStep(opts.step or 1)
        slider:SetObeyStepOnDrag(true)
        slider:SetSize(opts.width or 200, opts.height or 16)

        ---------------------------------------------------------------------
        -- Track (background)
        ---------------------------------------------------------------------
        local track = slider:CreateTexture(nil, "BACKGROUND")
        track:SetAllPoints(slider)
        track:SetColorTexture(0.25, 0.25, 0.25, 0.8)
        slider._track = track

        ---------------------------------------------------------------------
        -- Thumb (draggable handle)
        ---------------------------------------------------------------------
        local thumb = slider:CreateTexture(nil, "ARTWORK")
        thumb:SetSize(14, 20)
        thumb:SetColorTexture(0.9, 0.9, 0.9, 1)
        slider:SetThumbTexture(thumb)
        slider._thumb = thumb

        ---------------------------------------------------------------------
        -- Public helpers
        ---------------------------------------------------------------------
        function slider:SetRange(min, max)
            slider:SetMinMaxValues(min, max)
        end

        function slider:SetStep(step)
            slider:SetValueStep(step)
        end

        function slider:SetValueSafe(value)
            slider:SetValue(value)
        end

        function slider:GetValueSafe()
            return slider:GetValue()
        end

        function slider:SetOnValueChanged(handler)
            slider:SetScript("OnValueChanged", handler)
        end

        return slider
    end
end

-- Namespace injection
ns.UI_Slider = Slider

return Slider
