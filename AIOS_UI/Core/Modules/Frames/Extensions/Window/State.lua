--[[-----------------------------------------------------------------------------
AIOS_UI
File: Core/Modules/Frames/Extensions/Window/State.lua

Description:
  Window position persistence layer.

@version 0.2.0
-----------------------------------------------------------------------------]]--

local AIOS = _G.AIOS
if not AIOS then return end

local Saved = AIOS.Saved

local STORE_KEY = "UI_Window_State"

local fallback = {}

local function GetStore()
    if Saved and type(Saved.Get) == "function" then
        local db = Saved:Get(STORE_KEY)
        if not db then
            db = {}
            Saved:Set(STORE_KEY, db)
        end
        return db
    end
    return fallback
end

local State = {}

function State:Get(key)
    if not key then return end
    return GetStore()[key]
end

function State:Set(key, value)
    if not key or not value then return end
    GetStore()[key] = value
end

_G.AIOS_UI_WindowState = State
