--[[-----------------------------------------------------------------------------
AIOS_UI
File: Core/Modules/Frames/Layouts/BaseLayout/BaseLayout.lua

Description:
  Base layout container with nested layout support and batched updates.
  Boring is good.

@module UI_BaseLayout
@version 2.3.0
-----------------------------------------------------------------------------]]--

local ADDON_NAME, ns = ...

local BaseLayout = {}
BaseLayout.__index = BaseLayout

-------------------------------------------------------------------------------
-- Create
-------------------------------------------------------------------------------

function BaseLayout:Create(parent, opts)

    opts = opts or {}

    local frame = CreateFrame("Frame", nil, parent)

    local self = setmetatable({
        frame = frame,
        children = {},
        childMeta = setmetatable({}, {__mode="k"}),

        spacing = opts.spacing or 4,
        padding = opts.padding or {left=0,right=0,top=0,bottom=0},

        suspend = 0,
        dirty = false

    }, BaseLayout)

    frame._isLayoutContainer = true
    frame._layout = self

    if opts.autoRefresh ~= false then
        frame:SetScript("OnSizeChanged", function()
            self:RequestLayout()
        end)
    end

    return self
end

-------------------------------------------------------------------------------
-- Layout Suspension
-------------------------------------------------------------------------------

function BaseLayout:BeginUpdate()
    self.suspend = self.suspend + 1
end

function BaseLayout:EndUpdate()

    if self.suspend > 0 then
        self.suspend = self.suspend - 1
    end

    if self.suspend == 0 and self.dirty then
        self.dirty = false
        self:RequestLayout()
    end

end

-------------------------------------------------------------------------------
-- Child Management
-------------------------------------------------------------------------------

function BaseLayout:Add(child, opts)

    if not child then return self end

    if self.childMeta[child] then
        return self
    end

    opts = opts or {}

    local margin = opts.margin or {}

    self.childMeta[child] = {
        weight = opts.weight or 1,
        minSize = opts.minSize or 0,
        maxSize = opts.maxSize or math.huge,

        margin = {
            top = margin.top or 0,
            bottom = margin.bottom or 0,
            left = margin.left or 0,
            right = margin.right or 0
        },

        align = opts.align or "start",
        grow = opts.grow or 0,
        shrink = opts.shrink or 1,
        basis = opts.basis,
        order = opts.order or 0
    }

    table.insert(self.children, child)

    child:SetParent(self.frame)
    child._layoutParent = self

    if not child._layoutHooks then

        child:HookScript("OnShow", function()
            if child._layoutParent then
                child._layoutParent:RequestLayout()
            end
        end)

        child:HookScript("OnHide", function()
            if child._layoutParent then
                child._layoutParent:RequestLayout()
            end
        end)

        child._layoutHooks = true
    end

    self:MarkDirty()

    return self
end

function BaseLayout:Remove(child)

    for i,v in ipairs(self.children) do
        if v == child then
            table.remove(self.children,i)
            self.childMeta[child] = nil
            child._layoutParent = nil
            child:ClearAllPoints()
            break
        end
    end

    self:MarkDirty()

    return self
end

function BaseLayout:Clear()

    for _,child in ipairs(self.children) do
        child._layoutParent = nil
        child:ClearAllPoints()
    end

    wipe(self.children)
    wipe(self.childMeta)

    self:MarkDirty()

    return self
end

-------------------------------------------------------------------------------
-- Configuration
-------------------------------------------------------------------------------

function BaseLayout:SetSpacing(value)

    self.spacing = value or 4
    self:MarkDirty()

    return self
end

function BaseLayout:SetPadding(left,right,top,bottom)

    self.padding = {
        left = left or 0,
        right = right or left or 0,
        top = top or left or 0,
        bottom = bottom or top or left or 0
    }

    self:MarkDirty()

    return self
end

-------------------------------------------------------------------------------
-- Dirty Layout Handling
-------------------------------------------------------------------------------

function BaseLayout:MarkDirty()

    if self.suspend > 0 then
        self.dirty = true
        return
    end

    self:RequestLayout()

end

-------------------------------------------------------------------------------
-- Layout Propagation
-------------------------------------------------------------------------------

function BaseLayout:RequestLayout()

    self:Refresh()

    local parent = self.frame:GetParent()

    while parent do
        if parent._layout then
            parent._layout:Refresh()
        end
        parent = parent:GetParent()
    end

end

-------------------------------------------------------------------------------
-- Utilities
-------------------------------------------------------------------------------

function BaseLayout:GetVisibleChildren()

    local visible = {}

    for _,child in ipairs(self.children) do
        if child:IsShown() then
            table.insert(visible,child)
        end
    end

    return visible
end

function BaseLayout:GetFrame()
    return self.frame
end

-------------------------------------------------------------------------------
-- Override in subclasses
-------------------------------------------------------------------------------

function BaseLayout:Refresh()
    -- Implemented by Stack, Flex, Grid
end

-------------------------------------------------------------------------------
-- Export
-------------------------------------------------------------------------------

ns.BaseLayout = BaseLayout