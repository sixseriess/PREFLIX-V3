sub init()
    m.status = m.top.findNode("catalogStatus")
    m.grid = m.top.findNode("catalogGrid")
    m.details = m.top.findNode("catalogDetails")
    m.modes = m.top.findNode("catalogModes")
    m.task = m.top.findNode("catalogTask")
    m.apiKey = getCatalogApiKey()
    m.hasLoaded = false
    m.top.observeField("visible", "onVisibilityChanged")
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

    m.modes.observeField("buttonSelected", "onModeSelected")
    m.grid.observeField("itemSelected", "onItemSelected")
    m.task.observeField("results", "onResults")
    m.task.observeField("errorMessage", "onErrorMessage")
    m.top.closeRequested = false
    m.modes.buttonSelected = 0
end sub

sub closeCatalog()
    m.task.control = "STOP"
    m.top.visible = false
    m.top.closeRequested = true
end sub

sub onVisibilityChanged()
    if m.top.visible
        m.modes.setFocus(true)
        if not m.hasLoaded
            m.hasLoaded = true
            loadMode(0)
        end if
    else
        m.task.control = "STOP"
    end if
end sub

sub loadMode(index as Integer)
    if index < 0 or index >= m.modeNames.count() then return
    m.status.text = "Loading " + m.modeNames[index] + " titles..."
    m.details.text = "Choose a movie or show to view its overview."
    m.task.control = "STOP"
    m.task.apiKey = m.apiKey
    m.task.mode = m.modeNames[index]
    m.task.control = "RUN"
end sub

sub onModeSelected()
    index = m.modes.buttonSelected
    if index = 4
        closeCatalog()
    else
        loadMode(index)
    end if
end sub

sub onResults()
    if m.task.errorMessage <> invalid and m.task.errorMessage <> ""
        m.status.text = m.task.errorMessage
        m.grid.content = CreateObject("roSGNode", "ContentNode")
        return
    end if

    items = m.task.results
    content = CreateObject("roSGNode", "ContentNode")
    count = 0
    if items <> invalid
        for each item in items
            if item.poster_path <> invalid and item.poster_path <> ""
                node = content.CreateChild("ContentNode")
                if item.title <> invalid then node.title = item.title
                if item.name <> invalid then node.title = item.name
                node.shortDescriptionLine1 = node.title
                node.hdPosterUrl = "https://image.tmdb.org/t/p/w342" + item.poster_path
                if item.overview <> invalid then node.description = item.overview
                if item.release_date <> invalid then node.shortDescriptionLine2 = Left(item.release_date, 4)
                if item.first_air_date <> invalid then node.shortDescriptionLine2 = Left(item.first_air_date, 4)
                count = count + 1
            end if
        end for
    end if
    m.grid.content = content
    m.status.text = StrI(count) + " titles loaded from TMDB."
    if count = 0
        if m.apiKey = "" or m.apiKey = "YOUR_TMDB_API_KEY"
            m.status.text = "TMDB is not configured: add the TMDB_API_KEY secret in GitHub Actions and rebuild."
        else
            m.status.text = "TMDB returned no posters. Check the API key and Roku internet connection."
        end if
    end if
end sub

sub onErrorMessage()
    if m.task.errorMessage <> invalid and m.task.errorMessage <> ""
        m.status.text = m.task.errorMessage
    end if
end sub

sub onItemSelected()
    index = m.grid.itemSelected
    if index < 0 then return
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
        m.grid.setFocus(true)
        return true
    end if
    return false
end function