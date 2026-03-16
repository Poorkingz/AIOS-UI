--[[-----------------------------------------------------------------------------
AIOS_UI
File: Core/Modules/Frames/Widgets/Button/Button.lua

Description:
  Button widget implementation.
  Provides a clickable button with reactive AIOS_State bindings.

@submodule UI::Frames::Widgets::Button
@version 0.1.0

@fields
  Attach function
-----------------------------------------------------------------------------]]--

local ADDON_NAME, ns = ...
local Button = {}

function Button:Attach(frames)

    ---------------------------------------------------------------------------
    -- Create
    ---------------------------------------------------------------------------
    ---Create a UI Button
    ---@param parent Frame
    ---@param opts table?
    ---@return Button
    function Button:Create(parent, opts)
        opts = opts or {}

        -----------------------------------------------------------------------
        -- Base frame (Core primitive)
        -----------------------------------------------------------------------
        local btn = frames:CreateFrame("Button", parent)
        btn:RegisterForClicks("AnyUp")
        btn:SetSize(opts.width or 120, opts.height or 32)

        -----------------------------------------------------------------------
        -- Background
        -----------------------------------------------------------------------
        local bg = btn:CreateTexture(nil, "BACKGROUND")
        bg:SetAllPoints(btn)
        bg:SetColorTexture(0.20, 0.20, 0.20, 1)

        -----------------------------------------------------------------------
        -- Label
        -----------------------------------------------------------------------
        local label = btn:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        label:SetPoint("CENTER")
        label:SetText(opts.text or "Button")

        -----------------------------------------------------------------------
        -- Internal state
        -----------------------------------------------------------------------
        btn._bg    = bg
        btn._label = label
        btn._busy  = false

        -----------------------------------------------------------------------
        -- Visual helpers
        -----------------------------------------------------------------------
        function btn:SetText(text)
            btn._label:SetText(text or "")
        end

        function btn:SetEnabledState(enabled)
            if enabled == false then
                btn:Disable()
                btn._bg:SetColorTexture(0.10, 0.10, 0.10, 1)
            else
                btn:Enable()
                btn._bg:SetColorTexture(0.20, 0.20, 0.20, 1)
            end
        end

        function btn:SetBusyState(busy)
            btn._busy = busy and true or false
            if btn._busy then
                btn._bg:SetColorTexture(0.15, 0.15, 0.15, 1)
            else
                btn._bg:SetColorTexture(0.20, 0.20, 0.20, 1)
            end
        end

        -----------------------------------------------------------------------
        -- Interaction
        -----------------------------------------------------------------------
        function btn:SetOnClick(handler)
            btn:SetScript("OnClick", function(self, ...)
                if btn._busy then
                    return
                end
                handler(self, ...)
            end)
        end

        -----------------------------------------------------------------------
        -- AIOS_State bindings (CORRECT CONTRACT)
        -----------------------------------------------------------------------
        function btn:BindEnabled(state)
            if not state or type(state.Bind) ~= "function" then
                error("Button:BindEnabled expects AIOS_State<boolean>")
            end

            btn:SetEnabledState(state:Get())
            state:Bind(function(value)
                btn:SetEnabledState(value)
            end)
        end

        function btn:BindText(state)
            if not state or type(state.Bind) ~= "function" then
                error("Button:BindText expects AIOS_State<string>")
            end

            btn:SetText(state:Get())
            state:Bind(function(value)
                btn:SetText(value)
            end)
        end

        function btn:BindBusy(state)
            if not state or type(state.Bind) ~= "function" then
                error("Button:BindBusy expects AIOS_State<boolean>")
            end

            btn:SetBusyState(state:Get())
            state:Bind(function(value)
                btn:SetBusyState(value)
            end)
        end

        return btn
    end
end

-- Namespace injection (passive module)
ns.UI_Button = Button

return Button
