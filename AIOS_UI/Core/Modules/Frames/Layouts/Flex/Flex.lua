--[[-----------------------------------------------------------------------------
AIOS_UI
File: Core/Modules/Frames/Layouts/Flex/Flex.lua

Description:
  Flexbox-style layout. Row/column flow with wrap, grow, shrink support.
  Simplified for WoW - stable and predictable.

@module UI_Flex
@version 2.1.0
-----------------------------------------------------------------------------]]--

local ADDON_NAME, ns = ...

local Flex = {}
Flex.__index = Flex

setmetatable(Flex,{__index = ns.BaseLayout})

-------------------------------------------------------------------------------
-- Create
-------------------------------------------------------------------------------

function Flex:Create(parent, opts)

    opts = opts or {}

    local self = ns.BaseLayout:Create(parent, opts)
    setmetatable(self, Flex)

    self.direction = opts.direction or "row"
    self.wrap = opts.wrap or "nowrap"
    self.justifyContent = opts.justifyContent or "start"
    self.alignItems = opts.alignItems or "stretch"
    self.gap = opts.gap or {row = self.spacing, column = self.spacing}

    return self
end

-------------------------------------------------------------------------------
-- Refresh
-------------------------------------------------------------------------------

function Flex:Refresh()

    local isRow = self.direction == "row" or self.direction == "row-reverse"
    local isReverse = self.direction == "row-reverse" or self.direction == "column-reverse"
    local shouldWrap = self.wrap ~= "nowrap"

    local frameWidth = self.frame:GetWidth() or 0
    local frameHeight = self.frame:GetHeight() or 0
    local pad = self.padding

    local mainSize = isRow and (frameWidth - pad.left - pad.right)
                          or (frameHeight - pad.top - pad.bottom)

    local crossSize = isRow and (frameHeight - pad.top - pad.bottom)
                           or (frameWidth - pad.left - pad.right)

    ----------------------------------------------------------------------------
    -- Collect visible items
    ----------------------------------------------------------------------------

    local items = {}

    for _,child in ipairs(self.children) do

        if child:IsShown() then

            local meta = self.childMeta[child]

            table.insert(items,{
                frame = child,
                meta = meta,
                basis = meta.basis or (isRow and (child:GetWidth() or 0) or (child:GetHeight() or 0)),
                grow = meta.grow or 0,
                shrink = meta.shrink or 1,
                order = meta.order or 0
            })

        end
    end

    if #items == 0 then return end

    table.sort(items,function(a,b) return a.order < b.order end)

    ----------------------------------------------------------------------------
    -- Build lines
    ----------------------------------------------------------------------------

    local lines = {}
    local currentLine = {items={},mainSize=0}
    local baseGap = isRow and self.gap.column or self.gap.row

    for _,item in ipairs(items) do

        local size = item.basis
        local newSize = currentLine.mainSize + (#currentLine.items>0 and baseGap or 0) + size

        if shouldWrap and #currentLine.items>0 and newSize>mainSize then

            table.insert(lines,currentLine)
            currentLine = {items={item},mainSize=size}

        else

            table.insert(currentLine.items,item)
            currentLine.mainSize = newSize

        end
    end

    table.insert(lines,currentLine)

    ----------------------------------------------------------------------------
    -- Determine cross size of each line
    ----------------------------------------------------------------------------

    for i,line in ipairs(lines) do

        local maxCross = 0

        for _,item in ipairs(line.items) do

            local cross = isRow and (item.frame:GetHeight() or 0)
                                or (item.frame:GetWidth() or 0)

            if cross > maxCross then
                maxCross = cross
            end

        end

        line.crossSize = maxCross

    end

    ----------------------------------------------------------------------------
    -- Layout lines
    ----------------------------------------------------------------------------

    local crossPos = isRow and pad.top or pad.left

    for _,line in ipairs(lines) do

        local contentSize = line.mainSize
        local lineGap = baseGap
        local mainPos = isRow and pad.left or pad.top

        if self.justifyContent == "end" then
            mainPos = mainSize - contentSize + mainPos

        elseif self.justifyContent == "center" then
            mainPos = (mainSize - contentSize)/2 + mainPos

        elseif self.justifyContent == "between" and #line.items>1 then
            lineGap = (mainSize - contentSize)/(#line.items-1)

        elseif self.justifyContent == "around" and #line.items>0 then
            lineGap = (mainSize - contentSize)/#line.items
            mainPos = mainPos + lineGap/2

        elseif self.justifyContent == "evenly" and #line.items>0 then
            lineGap = (mainSize - contentSize)/(#line.items+1)
            mainPos = mainPos + lineGap
        end

        ----------------------------------------------------------------------------
        -- Grow / shrink calculations
        ----------------------------------------------------------------------------

        local totalGrow = 0
        local totalShrink = 0

        for _,it in ipairs(line.items) do
            totalGrow = totalGrow + it.grow
            totalShrink = totalShrink + it.shrink
        end

        local extraSpace = mainSize - contentSize

        ----------------------------------------------------------------------------
        -- Position items
        ----------------------------------------------------------------------------

        for _,item in ipairs(line.items) do

            local child = item.frame
            local meta = item.meta
            local margin = meta.margin or {}

            local ml = margin.left or 0
            local mr = margin.right or 0
            local mt = margin.top or 0
            local mb = margin.bottom or 0

            local finalMain = item.basis

            if extraSpace > 0 and totalGrow > 0 then
                finalMain = item.basis + (extraSpace * (item.grow / totalGrow))
            elseif extraSpace < 0 and totalShrink > 0 then
                finalMain = item.basis + (extraSpace * (item.shrink / totalShrink))
            end

            local itemCross = isRow and (child:GetHeight() or 0)
                                   or (child:GetWidth() or 0)

            local crossOffset = 0

            if self.alignItems == "end" then
                crossOffset = line.crossSize - itemCross

            elseif self.alignItems == "center" then
                crossOffset = (line.crossSize - itemCross)/2

            elseif self.alignItems == "stretch" then
                itemCross = line.crossSize - mt - mb
            end

            child:ClearAllPoints()

            if isRow then

                local x = isReverse and (mainSize-mainPos-finalMain) or mainPos
                local y = crossPos + crossOffset

                child:SetPoint("TOPLEFT",self.frame,"TOPLEFT",x+ml,-(y+mt))

                if self.alignItems=="stretch" then
                    child:SetHeight(itemCross)
                end

            else

                local x = crossPos + crossOffset
                local y = isReverse and (mainSize-mainPos-finalMain) or mainPos

                child:SetPoint("TOPLEFT",self.frame,"TOPLEFT",x+ml,-(y+mt))

                if self.alignItems=="stretch" then
                    child:SetWidth(itemCross)
                end
            end

            mainPos = mainPos + finalMain + lineGap

        end

        crossPos = crossPos + line.crossSize + self.gap.row

    end

end

-------------------------------------------------------------------------------
-- Quick Presets
-------------------------------------------------------------------------------

function Flex:AsRow()
    self.direction = "row"
    self:Refresh()
    return self
end

function Flex:AsColumn()
    self.direction = "column"
    self:Refresh()
    return self
end

function Flex:Center()
    self.justifyContent = "center"
    self.alignItems = "center"
    self:Refresh()
    return self
end

-------------------------------------------------------------------------------
-- Export
-------------------------------------------------------------------------------

ns.Flex = Flex