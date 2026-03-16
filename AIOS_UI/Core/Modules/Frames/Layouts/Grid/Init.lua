--[[-----------------------------------------------------------------------------
AIOS_UI
File: Core/Modules/Frames/Layouts/Grid/Init.lua

Description:
  Grid widget service bootstrap.

  Registers the Grid layout widget with the ServiceRegistry so
  addons can access it via:

      SR:Get("UI::Frames::Grid")

@service UI::Frames::Grid
@version 0.1.0
-----------------------------------------------------------------------------]]--

local ADDON_NAME, ns = ...

local AIOS = _G.AIOS
if not AIOS then return end

local SR = AIOS.ServiceRegistry
if not SR then return end

SR:Define("UI::Frames::Grid", "0.1.0", function()

    ---------------------------------------------------------------------------
    -- Resolve implementation
    ---------------------------------------------------------------------------

    local GridImpl = ns.Grid
    if not GridImpl then
        print("Grid Init: ns.Grid not found!")
        return
    end

    ---------------------------------------------------------------------------
    -- Public API
    ---------------------------------------------------------------------------

    local API = {}

    function API:Create(parent, opts)
        return GridImpl:Create(parent, opts)
    end

    return API

end)