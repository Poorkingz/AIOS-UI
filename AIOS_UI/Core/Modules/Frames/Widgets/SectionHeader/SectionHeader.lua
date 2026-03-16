--[[-----------------------------------------------------------------------------
AIOS_UI
File: Core/Modules/Frames/Widgets/SectionHeader/SectionHeader.lua

Description:
  SectionHeader widget primitive.
  Provides a labeled section divider for UI grouping.

@submodule UI::Frames::Widgets::SectionHeader
@version 0.1.0
-----------------------------------------------------------------------------]]--

local ADDON_NAME, ns = ...
local SectionHeader = {}

function SectionHeader:Attach(frames)

    ---------------------------------------------------------------------------
    -- Create
    ---------------------------------------------------------------------------
    ---Create a SectionHeader
    ---@param parent Frame
    ---@param opts table?
    ---@return Frame
    function SectionHeader:Create(parent, opts)
        opts = opts or {}

        local width = opts.width or 260

        local frame = frames:CreateFrame("Frame", parent)
        frame:SetSize(width, 32)

        -----------------------------------------------------------------------
        -- Title
        -----------------------------------------------------------------------
        local title = frame:CreateFontString(nil, "OVERLAY", opts.font or "GameFontNormal")
        title:SetPoint("TOPLEFT", frame, "TOPLEFT", 0, 0)
        title:SetText(opts.text or "")
        title:SetTextColor(0.85, 0.85, 0.85)

        -----------------------------------------------------------------------
        -- Divider line
        -----------------------------------------------------------------------
        local line = frame:CreateTexture(nil, "ARTWORK")
        line:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -6)
        line:SetPoint("TOPRIGHT", frame, "TOPRIGHT", 0, -6)
        line:SetHeight(1)
        line:SetColorTexture(0.25, 0.25, 0.25, 1)

        -----------------------------------------------------------------------
        -- Optional description
        -----------------------------------------------------------------------
        local totalHeight = 18
        if opts.description then
            local desc = frame:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
            desc:SetPoint("TOPLEFT", line, "BOTTOMLEFT", 0, -6)
            desc:SetWidth(width)
            desc:SetJustifyH("LEFT")
            desc:SetText(opts.description)
            desc:SetTextColor(0.6, 0.6, 0.6)
            totalHeight = totalHeight + desc:GetStringHeight() + 6
        end

        frame:SetHeight(totalHeight)

        return frame
    end
end

ns.UI_SectionHeader = SectionHeader
return SectionHeader
