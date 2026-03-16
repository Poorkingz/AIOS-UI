--[[-----------------------------------------------------------------------------
AIOS_UI
File: Core/Modules/Frames/Extensions/Window/Window.lua

Description:
  Draggable, persistent window behavior.

@version 0.2.1
-----------------------------------------------------------------------------]]--

local _, ns = ...

ns.UI_Window_Impl = {

    Attach = function(self, UIFrames)
        local CoreFrames = UIFrames._core
        if not CoreFrames then return end

        -----------------------------------------------------------------------
        -- Resolve State lazily (IMPORTANT)
        -----------------------------------------------------------------------
        local function GetState()
            return _G.AIOS_UI_WindowState
        end

        -----------------------------------------------------------------------
        -- Internal helpers
        -----------------------------------------------------------------------
        local function Restore(frame, key)
            if not key then return end
            local State = GetState()
            if not State then return end

            local pos = State:Get(key)
            if not pos then return end

            frame:ClearAllPoints()
            frame:SetPoint(
                pos.point or "CENTER",
                UIParent,
                pos.relPoint or "CENTER",
                pos.x or 0,
                pos.y or 0
            )
        end

        local function Save(frame, key)
            if not key then return end
            local State = GetState()
            if not State then return end

            local point, _, relPoint, x, y = frame:GetPoint()
            State:Set(key, {
                point    = point,
                relPoint = relPoint,
                x        = x,
                y        = y,
            })
        end

        local function MakeDraggable(frame, key)
            if frame._aiosWindow then return end
            frame._aiosWindow = true

            frame:SetMovable(true)
            frame:EnableMouse(true)
            frame:RegisterForDrag("LeftButton")

            frame:SetScript("OnDragStart", function(self)
                if self._windowLocked then return end
                self:StartMoving()
            end)

            frame:SetScript("OnDragStop", function(self)
                self:StopMovingOrSizing()
                Save(self, key)
            end)
        end

        -----------------------------------------------------------------------
        -- Public API
        -----------------------------------------------------------------------
        function UIFrames:SetWindow(frame, opts)
            if not frame then return end
            opts = opts or {}

            frame._windowKey    = opts.key
            frame._windowLocked = opts.locked or false

            MakeDraggable(frame, opts.key)
            Restore(frame, opts.key)
        end

        -----------------------------------------------------------------------
        -- Panel integration
        -----------------------------------------------------------------------
        local original = UIFrames.CreatePanel
        if original then
            UIFrames.CreatePanel = function(self, parent, opts)
                local panel = original(self, parent, opts)
                if panel and opts and opts.key then
                    self:SetWindow(panel, {
                        key    = opts.key,
                        locked = false,
                    })
                end
                return panel
            end
        end
    end
}
