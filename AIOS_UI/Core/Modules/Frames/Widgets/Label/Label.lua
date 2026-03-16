--[[-----------------------------------------------------------------------------
AIOS_UI
File: Core/Modules/Frames/Widgets/Label/Label.lua

Description:
  Label widget primitive.
  Simple text display element.

@submodule UI::Frames::Widgets::Label
@version 0.1.0
-----------------------------------------------------------------------------]]--

local ADDON_NAME, ns = ...
local Label = {}

function Label:Attach(frames)

    ---------------------------------------------------------------------------
    -- Create
    ---------------------------------------------------------------------------
    ---Create a Label
    ---@param parent Frame
    ---@param opts table?
    ---@return FontString
    function Label:Create(parent, opts)
        opts = opts or {}

        local fs = parent:CreateFontString(nil, "OVERLAY", opts.font or "GameFontNormal")
        fs:SetJustifyH(opts.justifyH or "LEFT")
        fs:SetJustifyV(opts.justifyV or "MIDDLE")

        if opts.width then
            fs:SetWidth(opts.width)
            fs:SetWordWrap(opts.wrap ~= false)
        end

        if opts.text then
            fs:SetText(opts.text)
        end

        -----------------------------------------------------------------------
        -- Public helpers
        -----------------------------------------------------------------------
        function fs:SetTextColorRGB(r, g, b, a)
            fs:SetTextColor(r, g, b, a or 1)
        end

        return fs
    end
end

ns.UI_Label = Label
return Label
