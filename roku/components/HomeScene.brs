sub init()
    m.categories = [
        { title: "MOVIES & SHOWS", services: [
            { title: "Tubi", detail: "Free movies and TV", appId: "41468" },
            { title: "Pluto TV", detail: "Free live channels and on-demand", appId: "74519" },
            { title: "Plex", detail: "Free streaming and personal media", appId: "13535" },
            { title: "YouTube", detail: "Official video platform", appId: "837" }
        ] },
        { title: "ANIME", services: [
            { title: "Crunchyroll", detail: "Official anime streaming app" },
            { title: "Tubi", detail: "Free anime selection", appId: "41468" },
            { title: "YouTube", detail: "Official anime channels", appId: "837" }
        ] },
        { title: "MANGA", services: [
            { title: "MANGA Plus", detail: "Official manga publisher service — use its supported app or website" },
            { title: "VIZ", detail: "Official manga publisher and reading service" }
        ] },
        { title: "LIVE TV & SPORTS", services: [
            { title: "Pluto TV", detail: "Free live channels", appId: "74519" },
            { title: "Plex", detail: "Free live TV channels", appId: "13535" },
            { title: "YouTube", detail: "Official sports and broadcaster channels", appId: "837" }
        ] },
        { title: "PAID SERVICES", services: [
            { title: "Netflix", detail: "Subscription service — install its official Roku channel" },
            { title: "Disney+", detail: "Subscription service — install its official Roku channel" },
            { title: "Hulu", detail: "Subscription service — install its official Roku channel" },
            { title: "Prime Video", detail: "Subscription service — install its official Roku channel" },
            { title: "Apple TV+", detail: "Subscription service — install its official Roku channel" },
            { title: "Paramount+", detail: "Subscription service — install its official Roku channel" },
            { title: "Peacock", detail: "Subscription service — install its official Roku channel" },
            { title: "Max", detail: "Subscription service — install its official Roku channel" }
        ] },
        { title: "APPS", services: [
            { title: "The Roku Channel", detail: "Free and subscription entertainment" },
            { title: "Tubi", detail: "Free movies and TV", appId: "41468" },
            { title: "Pluto TV", detail: "Free live channels and on-demand", appId: "74519" },
            { title: "Plex", detail: "Streaming and personal media", appId: "13535" },
            { title: "YouTube", detail: "Video platform", appId: "837" }
        ] }
    ]

    m.categoryButtons = m.top.findNode("categoryButtons")
    m.serviceButtons = m.top.findNode("serviceButtons")
    m.searchBox = m.top.findNode("searchBox")
    m.sectionTitle = m.top.findNode("sectionTitle")
    m.sectionHint = m.top.findNode("sectionHint")
    m.status = m.top.findNode("status")
    m.activeCategory = 0
    m.visibleServices = []

    for each category in m.categories
        button = CreateObject("roSGNode", "Button")
        button.text = category.title
        button.minWidth = 170
        button.maxWidth = 185
        button.height = 58
        m.categoryButtons.appendChild(button)
    end for

    m.categoryButtons.observeField("buttonSelected", "onCategorySelected")
    m.serviceButtons.observeField("buttonSelected", "onServiceSelected")
    m.searchBox.observeField("text", "onSearchChanged")
    m.categoryButtons.setFocus(true)
    m.categoryButtons.buttonSelected = 0
    showCategory(0)
end sub

sub onCategorySelected()
    index = m.categoryButtons.buttonSelected
    if index >= 0 and index < m.categories.count()
        m.activeCategory = index
        if m.searchBox.text <> invalid and m.searchBox.text <> ""
            m.searchBox.text = ""
        else
            showCategory(index)
        end if
    end if
end sub

sub onSearchChanged()
    query = LCase(Trim(m.searchBox.text))
    if query = ""
        showCategory(m.activeCategory)
        return
    end if

    m.visibleServices = []
    for each category in m.categories
        for each service in category.services
            if Instr(1, LCase(service.title + " " + service.detail + " " + category.title), query) > 0
                entry = {
                    title: service.title
                    detail: service.detail
                    category: category.title
                }
                if service.DoesExist("appId") then entry.appId = service.appId
                m.visibleServices.Push(entry)
            end if
        end for
    end for

    m.sectionTitle.text = "SEARCH RESULTS"
    m.sectionHint.text = StrI(m.visibleServices.count()) + " matching services"
    renderServices()
end sub

sub showCategory(index)
    category = m.categories[index]
    m.visibleServices = []
    for each service in category.services
        entry = {
            title: service.title
            detail: service.detail
            category: category.title
        }
        if service.DoesExist("appId") then entry.appId = service.appId
        m.visibleServices.Push(entry)
    end for
    m.sectionTitle.text = category.title
    m.sectionHint.text = "Select a service to see its availability on Roku."
    renderServices()
end sub

sub renderServices()
    clearServiceButtons()
    if m.visibleServices.count() = 0
        m.sectionHint.text = "No matching services. Try another search."
        return
    end if

    for each service in m.visibleServices
        button = CreateObject("roSGNode", "Button")
        button.text = service.title
        button.minWidth = 190
        button.maxWidth = 220
        button.height = 76
        m.serviceButtons.appendChild(button)
    end for
end sub

sub clearServiceButtons()
    while m.serviceButtons.getChildCount() > 0
        m.serviceButtons.removeChild(m.serviceButtons.getChild(0))
    end while
end sub

sub onServiceSelected()
    index = m.serviceButtons.buttonSelected
    if index < 0 or index >= m.visibleServices.count() then return
    service = m.visibleServices[index]
    if service.DoesExist("appId")
        m.status.text = "Opening " + service.title + "..."
        m.top.launchAppId = service.appId
    else
        m.status.text = service.title + ": " + service.detail + ". Install its official Roku app if available."
    end if
end sub

function onKeyEvent(key as String, press as Boolean) as Boolean
    if not press then return false

    if key = "down" and m.searchBox.hasFocus()
        m.categoryButtons.setFocus(true)
        return true
    else if key = "up" and m.categoryButtons.hasFocus()
        m.searchBox.setFocus(true)
        return true
    else if key = "down" and m.categoryButtons.hasFocus()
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