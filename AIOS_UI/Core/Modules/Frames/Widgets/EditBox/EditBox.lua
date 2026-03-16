--[[-----------------------------------------------------------------------------
AIOS_UI
File: Core/Modules/Frames/Widgets/EditBox/EditBox.lua

Description:
  EditBox widget primitive.
  Single-line text input field.

@submodule UI::Frames::Widgets::EditBox
@version 0.1.0
-----------------------------------------------------------------------------]]--

local ADDON_NAME, ns = ...
local EditBox = {}

function EditBox:Attach(frames)

    ---------------------------------------------------------------------------
    -- Create
    ---------------------------------------------------------------------------
    ---Create an EditBox
    ---@param parent Frame
    ---@param opts table?
    ---@return EditBox
    function EditBox:Create(parent, opts)
        opts = opts or {}

        -----------------------------------------------------------------------
        -- Frame
        -----------------------------------------------------------------------
        local frame = frames:CreateFrame("Frame", parent)
        frame:SetSize(opts.width or 260, opts.height or 24)

        -----------------------------------------------------------------------
        -- Background
        -----------------------------------------------------------------------
        local bg = frame:CreateTexture(nil, "BACKGROUND")
        bg:SetAllPoints(frame)
        bg:SetColorTexture(0.15, 0.15, 0.15, 0.9)

        -----------------------------------------------------------------------
        -- EditBox
        -----------------------------------------------------------------------
        local edit = CreateFrame("EditBox", nil, frame)
        edit:SetAllPoints(frame)
        edit:SetFontObject(opts.font or "GameFontHighlight")
        edit:SetAutoFocus(false)
        edit:SetTextInsets(8, 8, 4, 4)

        if opts.maxLetters then
            edit:SetMaxLetters(opts.maxLetters)
        end

        if opts.numeric then
            edit:SetNumeric(true)
        end

        if opts.text then
            edit:SetText(opts.text)
        end

        -----------------------------------------------------------------------
        -- Focus visuals
        -----------------------------------------------------------------------
        edit:SetScript("OnEditFocusGained", function()
            bg:SetColorTexture(0.25, 0.25, 0.25, 1)
        end)

        edit:SetScript("OnEditFocusLost", function()
            bg:SetColorTexture(0.15, 0.15, 0.15, 0.9)
        end)

        -----------------------------------------------------------------------
        -- Commit handling
        -----------------------------------------------------------------------
        edit:SetScript("OnEnterPressed", function()
            edit:ClearFocus()
            if frame._onCommit then
                frame._onCommit(edit:GetText())
            end
        end)

        -----------------------------------------------------------------------
        -- Public API
        -----------------------------------------------------------------------
        frame._edit = edit

        function frame:SetText(text)
            edit:SetText(text or "")
        end

        function frame:GetText()
            return edit:GetText()
        end

        function frame:SetOnCommit(fn)
            frame._onCommit = fn
        end

        function frame:Focus()
            edit:SetFocus()
        end

        return frame
    end
end

ns.UI_EditBox = EditBox
return EditBox
