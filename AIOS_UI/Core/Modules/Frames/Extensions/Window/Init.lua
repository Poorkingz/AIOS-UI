--[[-----------------------------------------------------------------------------
AIOS_UI
File: Core/Modules/Frames/Extensions/Window/Init.lua

Description:
  Window extension bootstrap.

@version 0.2.0
-----------------------------------------------------------------------------]]--

local _, ns = ...

ns.UI_Window = {
    Attach = function(self, UIFrames)
        if not UIFrames or UIFrames._windowAttached then
            return
        end

        UIFrames._windowAttached = true

        if ns.UI_Window_Impl then
            ns.UI_Window_Impl:Attach(UIFrames)
        end
    end,
}
