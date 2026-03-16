--[[-----------------------------------------------------------------------------
AIOS_UI
File: Core/Bootstrap.lua

Description:
  AIOS_UI bootstrap.
  Establishes the UI module root and validates AIOS presence.

@module AIOS_UI::Bootstrap
@version 0.1.0
-----------------------------------------------------------------------------]]--

local ADDON_NAME, ns = ...

local AIOS = _G.AIOS
if not AIOS then
    return
end

-- Root namespace for AIOS_UI
ns.UI = ns.UI or {}

-- Marker for module presence / future diagnostics
ns.UI._loaded = true
