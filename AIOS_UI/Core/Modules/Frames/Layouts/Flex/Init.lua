local ADDON_NAME, ns = ...

ns.UI_Flex = {}

function ns.UI_Flex:Attach(UIFrames)

    UIFrames.Flex = {
        Create = function(_, parent, opts)
            return ns.Flex:Create(parent, opts)
        end
    }

end