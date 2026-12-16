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

    m.modes.buttonSelected = 0
    m.modes.observeField("buttonSelected", "onModeSelected")
    m.grid.observeField("itemSelected", "onItemSelected")
    m.task.observeField("state", "onTaskStateChanged")
    m.task.observeField("resultJson", "onResults")
    m.task.observeField("errorMessage", "onErrorMessage")
    m.top.observeField("visible", "onVisibilityChanged")
    m.top.closeRequested = false
end sub

sub closeCatalog()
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
    if index >= 0 and index < m.modeNames.count()
        loadMode(index)
    end if
end sub

sub loadMode(index as Integer)
    if index < 0 or index >= m.modeNames.count() then return
    requestedMode = m.modeNames[index]

    if m.task.state = "run"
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
    m.task.resultJson = ""
    m.task.control = "RUN"
end sub

sub onTaskStateChanged()
    if m.task.state <> "stop" then return
    if m.pendingMode = "" then return

    nextMode = m.pendingMode
    m.pendingMode = ""
    startMode(nextMode)
end sub

' This callback runs on the render thread. Parse the plain JSON string and
' create all ContentNodes here, never in the Task thread.
sub onResults()
    raw = m.task.resultJson
    if raw = invalid or raw = "" then return

    items = ParseJson(raw)
    if items = invalid
        m.status.text = "TMDB returned catalog data that could not be read."
        return
    end if

    content = CreateObject("roSGNode", "ContentNode")
    count = 0
    for each item in items
        if item.poster_path <> invalid and item.poster_path <> ""
            displayTitle = ""
            if item.title <> invalid then displayTitle = item.title
            if item.name <> invalid then displayTitle = item.name
            if displayTitle <> ""
                poster = content.CreateChild("ContentNode")
                poster.title = displayTitle
                poster.shortDescriptionLine1 = displayTitle
                poster.hdPosterUrl = "https://image.tmdb.org/t/p/w342" + item.poster_path
                if item.overview <> invalid then poster.description = item.overview

                releaseDate = ""
                if item.release_date <> invalid then releaseDate = item.release_date
                if item.first_air_date <> invalid then releaseDate = item.first_air_date
                if Len(releaseDate) >= 4 then poster.shortDescriptionLine2 = Left(releaseDate, 4)
                count = count + 1
            end if
        end if
    end for

    m.grid.content = content
    m.status.text = StrI(count) + " titles loaded from TMDB."
    if count = 0
        m.status.text = "TMDB returned no titles with poster artwork."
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
