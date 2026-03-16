--[[-----------------------------------------------------------------------------
AIOS_UI
File: Core/Modules/Frames/Layouts/Stack/Stack.lua

Description:
  Vertical stack layout. Simple, predictable, stable.

@module UI_Stack
@version 2.1.0
-----------------------------------------------------------------------------]]--

local ADDON_NAME, ns = ...

local Stack = {}
Stack.__index = Stack

setmetatable(Stack,{__index = ns.BaseLayout})

-------------------------------------------------------------------------------
-- Create
-------------------------------------------------------------------------------

function Stack:Create(parent,opts)

    opts = opts or {}

    local self = ns.BaseLayout:Create(parent,opts)
    setmetatable(self,Stack)

    self.distribution = opts.distribution or "natural"
    self.align = opts.align or "stretch"
    self.reverse = opts.reverse or false
    self.autoHeight = opts.autoHeight or false

    return self
end

-------------------------------------------------------------------------------
-- Refresh
-------------------------------------------------------------------------------

function Stack:Refresh()

    local visible = self:GetVisibleChildren()
    local count = #visible

    if count == 0 then
        if self.autoHeight then
            self.frame:SetHeight(0.001)
        end
        return
    end

    local frameWidth = self.frame:GetWidth() or 0
    local frameHeight = self.frame:GetHeight() or 0
    local pad = self.padding

    local availableWidth = frameWidth - pad.left - pad.right
    local availableHeight = frameHeight - pad.top - pad.bottom

    ----------------------------------------------------------------------------
    -- Height calculations
    ----------------------------------------------------------------------------

    local totalFixedHeight = 0
    local totalWeight = 0
    local spacingTotal = (count-1) * self.spacing

    for _,child in ipairs(visible) do

        local meta = self.childMeta[child]
        local h = child:GetHeight() or 0

        if self.distribution == "weighted" then
            totalWeight = totalWeight + meta.weight
        else
            totalFixedHeight = totalFixedHeight + h
        end

    end

    local remainingSpace = availableHeight - totalFixedHeight - spacingTotal

    local perChildHeight
    if self.distribution == "even" then
        perChildHeight = (availableHeight - spacingTotal) / count
    end

    ----------------------------------------------------------------------------
    -- Position children
    ----------------------------------------------------------------------------

    local y = pad.top

    local start = self.reverse and count or 1
    local finish = self.reverse and 1 or count
    local step = self.reverse and -1 or 1

    for i=start,finish,step do

        local child = visible[i]
        local meta = self.childMeta[child]
        local margin = meta.margin or {}

        local mt = margin.top or 0
        local mb = margin.bottom or 0
        local ml = margin.left or 0
        local mr = margin.right or 0

        local childWidth = child:GetWidth() or 0
        local childHeight = child:GetHeight() or 0

        ----------------------------------------------------------------------------
        -- Determine final height
        ----------------------------------------------------------------------------

        local finalHeight

        if self.distribution == "even" then

            finalHeight = perChildHeight - mt - mb

        elseif self.distribution == "weighted" and remainingSpace > 0 then

            finalHeight = childHeight + (remainingSpace * (meta.weight / totalWeight))

        else

            finalHeight = childHeight

        end

        finalHeight = math.max(meta.minSize or 0,
                     math.min(meta.maxSize or math.huge,finalHeight))

        ----------------------------------------------------------------------------
        -- Horizontal alignment
        ----------------------------------------------------------------------------

        local x = pad.left + ml

        if self.align == "center" then

            x = pad.left + (availableWidth-childWidth)/2

        elseif self.align == "end" then

            x = frameWidth - pad.right - childWidth - mr

        elseif self.align == "stretch" then

            childWidth = availableWidth - ml - mr

        end

        ----------------------------------------------------------------------------
        -- Apply position
        ----------------------------------------------------------------------------

        child:ClearAllPoints()

        child:SetPoint(
            "TOPLEFT",
            self.frame,
            "TOPLEFT",
            x,
            -(y + mt)
        )

        if self.align == "stretch" then
            child:SetWidth(childWidth)
        end

        y = y + finalHeight + self.spacing + mt + mb

    end

    ----------------------------------------------------------------------------
    -- Auto height
    ----------------------------------------------------------------------------

    if self.autoHeight then
        self.frame:SetHeight(y + pad.bottom)
    end

end

-------------------------------------------------------------------------------
-- Export
-------------------------------------------------------------------------------

ns.Stack = Stack