sub init()
    m.title = m.top.findNode("providerTitle")
    m.category = m.top.findNode("providerCategory")
    m.description = m.top.findNode("providerDescription")
    m.status = m.top.findNode("providerStatus")
    m.actions = m.top.findNode("providerActions")

    m.actionButton = CreateObject("roSGNode", "Button")
    m.actionButton.minWidth = 260
    m.actionButton.maxWidth = 340
    m.actionButton.height = 64
    m.actions.appendChild(m.actionButton)
    m.actions.buttonSelected = 0
    m.actions.observeField("buttonSelected", "onActionSelected")

    m.top.observeField("serviceTitle", "refresh")
    m.top.observeField("serviceCategory", "refresh")
    m.top.observeField("serviceDescription", "refresh")
    m.top.observeField("integrationStatus", "refresh")
    m.top.observeField("actionLabel", "refresh")
    m.top.observeField("actionEnabled", "refresh")
    refresh()
end sub

sub refresh()
    if m.title = invalid then return
    if m.top.serviceTitle <> invalid then m.title.text = m.top.serviceTitle
    if m.top.serviceCategory <> invalid then m.category.text = UCase(m.top.serviceCategory)
    if m.top.serviceDescription <> invalid then m.description.text = m.top.serviceDescription
    if m.top.integrationStatus <> invalid then m.status.text = m.top.integrationStatus
    if m.top.actionLabel <> invalid then m.actionButton.text = m.top.actionLabel
    m.actionButton.disabled = (m.top.actionEnabled <> true)
end sub

sub onActionSelected()
    if m.top.actionEnabled = true then m.top.actionRequested = true
end sub

function onKeyEvent(key as String, press as Boolean) as Boolean
    if not press then return false
    if key = "back"
        m.top.visible = false
        m.top.closeRequested = true
        return true
    else if key = "OK" and m.actions.hasFocus() and m.top.actionEnabled = true
        m.top.actionRequested = true
        return true
    end if
    return false
end function