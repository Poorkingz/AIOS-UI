--[[-----------------------------------------------------------------------------
AIOS_UI
Base Layout Module Init
-----------------------------------------------------------------------------]]--

local ADDON_NAME, ns = ...

ns.UI_BaseLayout = {}

function ns.UI_BaseLayout:Attach(UIFrames)

    UIFrames.BaseLayout = {
        Create = function(_, parent, opts)
            return ns.BaseLayout:Create(parent, opts)
        end
    }

end