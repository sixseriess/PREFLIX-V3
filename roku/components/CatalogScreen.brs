sub init()
    m.status = m.top.findNode("catalogStatus")
    m.grid = m.top.findNode("catalogGrid")
    m.details = m.top.findNode("catalogDetails")
    m.modes = m.top.findNode("catalogModes")
    m.task = m.top.findNode("catalogTask")
    m.apiKey = getCatalogApiKey()
    m.hasLoaded = false
    m.pendingMode = ""
    m.modeNames = ["trending", "movies", "shows", "toprated"]

    for each modeName in ["TRENDING", "MOVIES", "TV SHOWS", "TOP RATED", "BACK"]
        button = CreateObject("roSGNode", "NavButton")
        button.text = modeName
        if modeName = "BACK" then button.actionName = "closeCatalog"
        button.minWidth = 145
        button.maxWidth = 185
        button.height = 48
        m.modes.appendChild(button)
    end for

    ' Set the initial tab before observing it so startup does not launch a
    ' hidden, duplicate request.
    m.modes.buttonSelected = 0
    m.modes.observeField("buttonSelected", "onModeSelected")
    m.grid.observeField("itemSelected", "onItemSelected")
    m.task.observeField("state", "onTaskStateChanged")
    m.task.observeField("catalogContent", "onResults")
    m.task.observeField("errorMessage", "onErrorMessage")
    m.top.observeField("visible", "onVisibilityChanged")
    m.top.closeRequested = false
end sub

sub closeCatalog()
    ' Let an in-flight request finish in its Task thread. Restarting the same
    ' Task immediately after STOP can race its state transition.
    m.pendingMode = ""
    m.top.visible = false
    m.top.closeRequested = true
end sub

sub onVisibilityChanged()
    if m.top.visible
        m.modes.setFocus(true)
        if not m.hasLoaded
            m.hasLoaded = true
            loadMode(m.modes.buttonSelected)
        end if
    end if
end sub

sub onModeSelected()
    index = m.modes.buttonSelected
    ' The BACK button handles its own OK press in NavButton. Merely focusing
    ' that tab must not close Discover.
    if index >= 0 and index < m.modeNames.count()
        loadMode(index)
    end if
end sub

sub loadMode(index as Integer)
    if index < 0 or index >= m.modeNames.count() then return
    requestedMode = m.modeNames[index]

    if m.task.state = "run"
        ' Keep only the latest tab choice. Start it after the current Task
        ' reports STOP; never issue STOP and RUN back-to-back.
        m.pendingMode = requestedMode
        m.status.text = "Switching to " + requestedMode + " after the current request..."
        return
    end if

    startMode(requestedMode)
end sub

sub startMode(mode as String)
    m.pendingMode = ""
    m.status.text = "Loading " + mode + " titles..."
    m.details.text = "Choose a movie or show to view its overview."
    m.task.apiKey = m.apiKey
    m.task.mode = mode
    m.task.errorMessage = ""
    m.task.resultCount = 0
    m.task.control = "RUN"
end sub

sub onTaskStateChanged()
    if m.task.state <> "stop" then return
    if m.pendingMode = "" then return

    nextMode = m.pendingMode
    m.pendingMode = ""
    startMode(nextMode)
end sub

sub onResults()
    content = m.task.catalogContent
    if content = invalid then return

    ' The Task builds this ContentNode tree off the render thread. Assigning
    ' it here is one hand-off instead of constructing every poster on-screen.
    m.grid.content = content
    count = m.task.resultCount
    m.status.text = StrI(count) + " titles loaded from TMDB."

    if count = 0
        if m.apiKey = "" or m.apiKey = "YOUR_TMDB_API_KEY"
            m.status.text = "TMDB is not configured: add the TMDB_API_KEY secret in GitHub Actions and rebuild."
            m.hasLoaded = false
        else
            m.status.text = "TMDB returned no posters. Check the API key and Roku internet connection."
        end if
    else
        m.hasLoaded = true
    end if
end sub

sub onErrorMessage()
    if m.task.errorMessage <> invalid and m.task.errorMessage <> ""
        m.status.text = m.task.errorMessage
        m.grid.content = CreateObject("roSGNode", "ContentNode")
        m.hasLoaded = false
    end if
end sub

sub onItemSelected()
    index = m.grid.itemSelected
    if index < 0 or m.grid.content = invalid then return
    item = m.grid.content.getChild(index)
    if item <> invalid
        m.details.text = item.title + "  •  " + item.description
    end if
end sub

function onKeyEvent(key as String, press as Boolean) as Boolean
    if not press then return false
    if key = "back"
        closeCatalog()
        return true
    else if key = "up" and m.grid.isInFocusChain()
        m.modes.setFocus(true)
        return true
    else if key = "down" and m.modes.isInFocusChain()
        if m.grid.content <> invalid and m.grid.content.getChildCount() > 0
            m.grid.setFocus(true)
        end if
        return true
    end if
    return false
end function