local ADDON_NAME, ns = ...

ns.UI_Stack = {}

function ns.UI_Stack:Attach(UIFrames)

    UIFrames.Stack = {
        Create = function(_, parent, opts)
            return ns.Stack:Create(parent, opts)
        end
    }

end