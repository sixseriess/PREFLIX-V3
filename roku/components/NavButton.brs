function onKeyEvent(key as String, press as Boolean) as Boolean
    if not press then return false

    if key = "down"
        targetId = m.top.downFocusTarget
        if targetId <> invalid and targetId <> ""
            groupNode = m.top.getParent()
            sceneNode = groupNode.getParent()
            targetNode = sceneNode.findNode(targetId)
            if targetNode <> invalid
                targetNode.setFocus(true)
                return true
            end if
        end if
    end if

    if key = "OK"
        actionName = m.top.actionName
        if actionName = "closeCatalog"
            screen = m.top.getParent().getParent()
            screen.visible = false
            screen.closeRequested = true
            return true
        else if actionName = "previousPage" or actionName = "nextPage"
            sceneNode = m.top.getParent().getParent()
            sceneNode.callFunc("handlePageAction", actionName)
            return true
        end if
    end if
    return false
end function
