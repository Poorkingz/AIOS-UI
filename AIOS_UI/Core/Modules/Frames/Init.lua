--[[-----------------------------------------------------------------------------
AIOS_UI
File: Core/Modules/Frames/Init.lua

Description:
  UI Frames bridge.
  Extends Core::Frames with UI-level helpers and widgets.
  This is the single public UI surface for addons.

@service UI::Frames
@version 0.3.0
-----------------------------------------------------------------------------]]--

local ADDON_NAME, ns = ...

local AIOS = _G.AIOS
if not AIOS then return end

local SR = AIOS.ServiceRegistry
if not SR then return end

SR:Define("UI::Frames", "0.3.0", function()

    local CoreFrames = SR:Get("Core::Frames")
    if not CoreFrames or not CoreFrames:IsReady() then
        return
    end

    ---------------------------------------------------------------------------
    -- Proxy object (explicit surface)
    ---------------------------------------------------------------------------

    local UIFrames = {}

    -- Core primitives
    UIFrames.CreateFrame   = CoreFrames.CreateFrame
    UIFrames.CreateOverlay = CoreFrames.CreateOverlay
    UIFrames.Fill          = CoreFrames.Fill

    UIFrames._core = CoreFrames

    ---------------------------------------------------------------------------
    -- Base Containers
    ---------------------------------------------------------------------------

    if ns.UI_Panel then
        ns.UI_Panel:Attach(UIFrames)
    end

    if ns.UI_Window then
        ns.UI_Window:Attach(UIFrames)
    end

    ---------------------------------------------------------------------------
    -- Basic Widgets
    ---------------------------------------------------------------------------

    if ns.UI_Button then
        ns.UI_Button:Attach(UIFrames)
    end

    if ns.UI_Slider then
        ns.UI_Slider:Attach(UIFrames)
    end

    if ns.UI_Checkbox then
        ns.UI_Checkbox:Attach(UIFrames)
    end

    if ns.UI_Toggle then
        ns.UI_Toggle:Attach(UIFrames)
    end

    if ns.UI_Label then
        ns.UI_Label:Attach(UIFrames)
    end

    if ns.UI_EditBox then
        ns.UI_EditBox:Attach(UIFrames)
    end

    ---------------------------------------------------------------------------
    -- Selection / Data Widgets
    ---------------------------------------------------------------------------

    if ns.UI_Dropdown then
        ns.UI_Dropdown:Attach(UIFrames)
    end

    if ns.UI_RadioGroup then
        ns.UI_RadioGroup:Attach(UIFrames)
    end

    ---------------------------------------------------------------------------
    -- Progress / Visual Helpers
    ---------------------------------------------------------------------------

    if ns.UI_ProgressBar then
        ns.UI_ProgressBar:Attach(UIFrames)
    end

    if ns.UI_Divider then
        ns.UI_Divider:Attach(UIFrames)
    end

    if ns.UI_SectionHeader then
        ns.UI_SectionHeader:Attach(UIFrames)
    end

    ---------------------------------------------------------------------------
    -- Layout Constructors (Framework Systems)
    ---------------------------------------------------------------------------

    if ns.BaseLayout then
        UIFrames.CreateLayout = function(parent, opts)
            return ns.BaseLayout:Create(parent, opts)
        end
    end

    if ns.Stack then
        UIFrames.CreateStack = function(parent, opts)
            return ns.Stack:Create(parent, opts)
        end
    end

    if ns.Flex then
        UIFrames.CreateFlex = function(parent, opts)
            return ns.Flex:Create(parent, opts)
        end
    end

    if ns.Grid then
        UIFrames.CreateGrid = function(parent, opts)
            return ns.Grid:Create(parent, opts)
        end
    end

    ---------------------------------------------------------------------------
    -- Frame Pool System
    ---------------------------------------------------------------------------

    if ns.UI_Pool then
        ns.UI_Pool:Attach(UIFrames)
    end

    ---------------------------------------------------------------------------
    -- Ready
    ---------------------------------------------------------------------------

    return UIFrames

end)