--[[-----------------------------------------------------------------------------
AIOS_UI
File: Core/Modules/State/State.lua

Description:
  Reactive UI state primitive.
  Holds a value and notifies bindings on change.

@submodule UI::State
@version 0.1.0

@fields
  New      function  -- Creates a new state
  Get      function  -- Returns current value
  Set      function  -- Updates value
  Bind     function  -- Binds a callback
  Unbind   function  -- Removes a callback
-----------------------------------------------------------------------------]]--

local ADDON_NAME, ns = ...

local State = {}
State.__index = State

function State:New(initial)
    local o = setmetatable({}, self)
    o._value = initial
    o._bindings = {}
    return o
end

function State:Get()
    return self._value
end

function State:Set(value)
    if self._value == value then
        return
    end

    self._value = value

    for cb in pairs(self._bindings) do
        cb(value)
    end
end

function State:Bind(callback)
    if type(callback) ~= "function" then
        return
    end

    self._bindings[callback] = true
    callback(self._value)
end

function State:Unbind(callback)
    self._bindings[callback] = nil
end

-- Namespace injection (REQUIRED)
ns.UI_State = State

return State
