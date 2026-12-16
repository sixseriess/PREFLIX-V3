function onKeyEvent(key as String, press as Boolean) as Boolean
    if not press or key <> "down" then return false

    targetId = m.top.downFocusTarget
    if targetId = invalid or targetId = "" then return false

    groupNode = m.top.getParent()
    sceneNode = groupNode.getParent()
    targetNode = sceneNode.findNode(targetId)
    if targetNode <> invalid
        targetNode.setFocus(true)
        return true
    end if
    return false
end function
