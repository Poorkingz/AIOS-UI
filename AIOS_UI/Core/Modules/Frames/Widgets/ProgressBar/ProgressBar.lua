--[[-----------------------------------------------------------------------------
AIOS_UI
File: Core/Modules/Frames/Widgets/ProgressBar/ProgressBar.lua

Description:
  ProgressBar widget primitive.
  Visual indicator of progress (0–1 or 0–100).

@submodule UI::Frames::Widgets::ProgressBar
@version 0.1.0
-----------------------------------------------------------------------------]]--

local ADDON_NAME, ns = ...
local ProgressBar = {}

function ProgressBar:Attach(frames)

    ---------------------------------------------------------------------------
    -- Create
    ---------------------------------------------------------------------------
    ---Create a ProgressBar
    ---@param parent Frame
    ---@param opts table?
    ---@return Frame
    function ProgressBar:Create(parent, opts)
        opts = opts or {}

        local min   = opts.min or 0
        local max   = opts.max or 100
        local value = opts.value or min

        -----------------------------------------------------------------------
        -- Frame
        -----------------------------------------------------------------------
        local frame = frames:CreateFrame("Frame", parent)
        frame:SetSize(opts.width or 260, opts.height or 16)

        -----------------------------------------------------------------------
        -- Background
        -----------------------------------------------------------------------
        local bg = frame:CreateTexture(nil, "BACKGROUND")
        bg:SetAllPoints(frame)
        bg:SetColorTexture(0.15, 0.15, 0.15, 0.9)

        -----------------------------------------------------------------------
        -- Fill
        -----------------------------------------------------------------------
        local fill = frame:CreateTexture(nil, "ARTWORK")
        fill:SetPoint("LEFT", frame, "LEFT", 0, 0)
        fill:SetHeight(frame:GetHeight())
        fill:SetColorTexture(0.25, 0.60, 0.25, 1)

        -----------------------------------------------------------------------
        -- Internal state
        -----------------------------------------------------------------------
        frame._min   = min
        frame._max   = max
        frame._value = value
        frame._fill  = fill

        -----------------------------------------------------------------------
        -- Update
        -----------------------------------------------------------------------
        local function Refresh()
            local pct = 0
            if frame._max > frame._min then
                pct = (frame._value - frame._min) / (frame._max - frame._min)
            end
            pct = math.max(0, math.min(1, pct))
            fill:SetWidth(frame:GetWidth() * pct)
        end

        -----------------------------------------------------------------------
        -- Public API
        -----------------------------------------------------------------------
        function frame:SetMinMax(minVal, maxVal)
            frame._min = minVal
            frame._max = maxVal
            Refresh()
        end

        function frame:SetValue(v)
            frame._value = v
            Refresh()
        end

        function frame:GetValue()
            return frame._value
        end

        Refresh()
        return frame
    end
end

ns.UI_ProgressBar = ProgressBar
return ProgressBar
