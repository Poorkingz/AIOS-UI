--[[-----------------------------------------------------------------------------
AIOS_UI
File: Core/Modules/Frames/Widgets/Panel/Panel.lua

Description:
  Panel widget primitive.
  Provides a semantic container with padding and optional background.

@submodule UI::Frames::Widgets::Panel
@version 0.1.0

@fields
  Attach function -- Attaches panel helpers to Frames
-----------------------------------------------------------------------------]]--

local ADDON_NAME, ns = ...
local Panel = {}

function Panel:Attach(frames)

    ---Create a panel container
    ---@param parent Frame?
    ---@param opts table? { width:number, height:number }
    ---@return Frame
    function frames:CreatePanel(parent, opts)
        opts = opts or {}

        local width  = opts.width  or 200
        local height = opts.height or 120

        local panel = frames:CreateFrame("Frame", parent)
        panel:SetSize(width, height)

        -----------------------------------------------------------------------
        -- Content frame (children go here)
        -----------------------------------------------------------------------
        local content = frames:CreateFrame("Frame", panel)
        content:SetPoint("TOPLEFT", panel, "TOPLEFT", 0, 0)
        content:SetPoint("BOTTOMRIGHT", panel, "BOTTOMRIGHT", 0, 0)

        panel._content = content

        -----------------------------------------------------------------------
        -- Background (optional)
        -----------------------------------------------------------------------
        local bg = panel:CreateTexture(nil, "BACKGROUND")
        bg:SetAllPoints(panel)
        bg:SetColorTexture(0, 0, 0, 0)
        panel._bg = bg

        -----------------------------------------------------------------------
        -- Public helpers
        -----------------------------------------------------------------------
        function panel:GetContent()
            return panel._content
        end

        function panel:SetPadding(l, r, t, b)
            l = l or 0
            r = r or l
            t = t or l
            b = b or t

            content:ClearAllPoints()
            content:SetPoint("TOPLEFT", panel, "TOPLEFT", l, -t)
            content:SetPoint("BOTTOMRIGHT", panel, "BOTTOMRIGHT", -r, b)
        end

        function panel:SetBackground(r, g, b, a)
            panel._bg:SetColorTexture(r, g, b, a or 1)
        end

        function panel:ClearBackground()
            panel._bg:SetColorTexture(0, 0, 0, 0)
        end

        return panel
    end
end

-- Namespace injection (required for UI::Frames Init)
ns.UI_Panel = Panel

return Panel
