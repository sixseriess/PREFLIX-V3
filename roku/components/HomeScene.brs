sub init()
    m.categories = [
        { title: "MOVIES & SHOWS", apps: [ { title: "TUBI", id: "41468" }, { title: "PLUTO TV", id: "74519" }, { title: "PLEX", id: "13535" } ] },
        { title: "ANIME", apps: [ { title: "YOUTUBE", id: "837" }, { title: "TUBI", id: "41468" } ] },
        { title: "MANGA", apps: [] },
        { title: "LIVE TV & SPORTS", apps: [ { title: "PLUTO TV", id: "74519" }, { title: "YOUTUBE", id: "837" } ] },
        { title: "PAID SERVICES", apps: [ { title: "YOUTUBE", id: "837" } ] },
        { title: "APPS", apps: [ { title: "PLEX", id: "13535" }, { title: "TUBI", id: "41468" } ] }
    ]
    m.categoryButtons = m.top.findNode("categoryButtons")
    m.serviceButtons = m.top.findNode("serviceButtons")
    m.sectionTitle = m.top.findNode("sectionTitle")
    m.sectionHint = m.top.findNode("sectionHint")
    m.status = m.top.findNode("status")
    for each category in m.categories
        button = CreateObject("roSGNode", "Button")
        button.text = category.title
        button.minWidth = 170
        button.maxWidth = 185
        button.height = 62
        m.categoryButtons.appendChild(button)
    end for
    m.categoryButtons.observeField("buttonSelected", "onCategorySelected")
    m.serviceButtons.observeField("buttonSelected", "onServiceSelected")
    m.categoryButtons.setFocus(true)
    m.categoryButtons.buttonSelected = 0
    showCategory(0)
end sub

sub onCategorySelected()
    index = m.categoryButtons.buttonSelected
    if index >= 0 and index < m.categories.count()
        showCategory(index)
    end if
end sub

sub showCategory(index)
    category = m.categories[index]
    m.sectionTitle.text = category.title
    clearServiceButtons()
    if category.apps.count() = 0
        m.sectionHint.text = "No dedicated manga reader is currently configured for Roku."
        m.status.text = "Roku channels cannot display the TBCPL website inside this app."
        return
    end if
    m.sectionHint.text = "Select an installed Roku app. Availability depends on your device and region."
    for each app in category.apps
        button = CreateObject("roSGNode", "Button")
        button.text = app.title
        button.minWidth = 210
        button.maxWidth = 230
        button.height = 86
        m.serviceButtons.appendChild(button)
    end for
end sub

sub clearServiceButtons()
    while m.serviceButtons.getChildCount() > 0
        m.serviceButtons.removeChild(m.serviceButtons.getChild(0))
    end while
end sub

sub onServiceSelected()
    categoryIndex = m.categoryButtons.buttonSelected
    appIndex = m.serviceButtons.buttonSelected
    if categoryIndex < 0 or categoryIndex >= m.categories.count() then return
    category = m.categories[categoryIndex]
    if appIndex < 0 or appIndex >= category.apps.count() then return
    app = category.apps[appIndex]
    m.status.text = "Opening " + app.title + "..."
    m.top.launchAppId = app.id
end sub

function onKeyEvent(key as String, press as Boolean) as Boolean
    if not press then return false
    if key = "down" and m.categoryButtons.hasFocus()
        if m.serviceButtons.getChildCount() > 0
            m.serviceButtons.setFocus(true)
            return true
        end if
    else if key = "up" and m.serviceButtons.hasFocus()
        m.categoryButtons.setFocus(true)
        return true
    end if
    return false
end function
