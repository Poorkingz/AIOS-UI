--[[-----------------------------------------------------------------------------
AIOS_UI
File: Core/Modules/Frames/Widgets/Divider/Divider.lua

Description:
  Divider / Spacer widget primitive.
  Visual separator with optional label.

@submodule UI::Frames::Widgets::Divider
@version 0.1.0
-----------------------------------------------------------------------------]]--

local ADDON_NAME, ns = ...
local Divider = {}

function Divider:Attach(frames)

    ---------------------------------------------------------------------------
    -- Create
    ---------------------------------------------------------------------------
    ---Create a Divider
    ---@param parent Frame
    ---@param opts table?
    ---@return Frame
    function Divider:Create(parent, opts)
        opts = opts or {}

        local height = opts.height or 1
        local spacing = opts.spacing or 12
        local width = opts.width or 260

        local frame = frames:CreateFrame("Frame", parent)
        frame:SetSize(width, height + spacing)

        -----------------------------------------------------------------------
        -- Line
        -----------------------------------------------------------------------
        local line = frame:CreateTexture(nil, "ARTWORK")
        line:SetPoint("TOPLEFT", frame, "TOPLEFT", 0, -spacing * 0.5)
        line:SetPoint("TOPRIGHT", frame, "TOPRIGHT", 0, -spacing * 0.5)
        line:SetHeight(height)
        line:SetColorTexture(0.25, 0.25, 0.25, 1)

        -----------------------------------------------------------------------
        -- Optional label
        -----------------------------------------------------------------------
        if opts.text then
            local label = frame:CreateFontString(nil, "OVERLAY", opts.font or "GameFontNormalSmall")
            label:SetText(opts.text)
            label:SetPoint("CENTER", line, "CENTER", 0, 0)
            label:SetTextColor(0.7, 0.7, 0.7)

            -- mask the line behind text
            local bg = frame:CreateTexture(nil, "BACKGROUND")
            bg:SetPoint("LEFT", label, "LEFT", -6, 0)
            bg:SetPoint("RIGHT", label, "RIGHT", 6, 0)
            bg:SetPoint("TOP", label, "TOP", 0, 2)
            bg:SetPoint("BOTTOM", label, "BOTTOM", 0, -2)
            bg:SetColorTexture(0.06, 0.06, 0.06, 1)
        end

        return frame
    end
end

ns.UI_Divider = Divider
return Divider
