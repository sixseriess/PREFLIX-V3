sub init()
    m.status = m.top.findNode("catalogStatus")
    m.details = m.top.findNode("catalogDetails")
    m.modes = m.top.findNode("catalogModes")

    for each modeName in ["TRENDING", "MOVIES", "TV SHOWS", "TOP RATED", "BACK"]
        button = CreateObject("roSGNode", "NavButton")
        button.text = modeName
        if modeName = "BACK" then button.actionName = "closeCatalog"
        button.minWidth = 145
        button.maxWidth = 185
        button.height = 48
        m.modes.appendChild(button)
    end for

    m.modes.buttonSelected = 0
    m.modes.observeField("buttonSelected", "onModeSelected")
    m.top.observeField("visible", "onVisibilityChanged")
    m.top.closeRequested = false
end sub

sub closeCatalog()
    m.top.visible = false
    m.top.closeRequested = true
end sub

sub onVisibilityChanged()
    if m.top.visible
        m.modes.setFocus(true)
        m.status.text = "Discover is open and responding. Select a tab or press BACK."
    end if
end sub

sub onModeSelected()
    index = m.modes.buttonSelected
    labels = ["Trending", "Movies", "TV Shows", "Top Rated", "Back"]
    if index < 0 or index >= labels.count() then return
    if index = 4
        closeCatalog()
    else
        m.status.text = labels[index] + " selected. Screen navigation is responsive."
        m.details.text = "Diagnostic mode is active. TMDB and poster loading are disabled for this test."
    end if
end sub

function onKeyEvent(key as String, press as Boolean) as Boolean
    if not press then return false
    if key = "back"
        closeCatalog()
        return true
    end if
    return false
end function
