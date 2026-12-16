sub init()
    m.regions = ["CANADA", "UNITED STATES"]
    m.categories = [
        { title: "MOVIES & SHOWS", services: [
            { title: "Tubi", detail: "Free, ad-supported movies and television.", appId: "41468", region: "BOTH" },
            { title: "Pluto TV", detail: "Free live channels and on-demand entertainment.", appId: "74519", region: "BOTH" },
            { title: "Plex", detail: "Free streaming, live channels and your personal media.", appId: "13535", region: "BOTH" },
            { title: "The Roku Channel", detail: "Free and subscription entertainment. Availability varies by country.", region: "US" },
            { title: "YouTube", detail: "Official videos, studios and broadcaster channels.", appId: "837", region: "BOTH" }
        ] },
        { title: "ANIME", services: [
            { title: "Crunchyroll", detail: "Official anime streaming service. Install its Roku channel where available.", region: "BOTH" },
            { title: "Tubi", detail: "Free anime selection, subject to regional catalogue.", appId: "41468", region: "BOTH" },
            { title: "YouTube", detail: "Official anime studio and distributor channels.", appId: "837", region: "BOTH" }
        ] },
        { title: "MANGA", services: [
            { title: "MANGA Plus", detail: "Official manga reading service. Reading is not supported inside this Roku channel.", region: "BOTH" },
            { title: "VIZ", detail: "Official manga publisher and reading service; not a Roku playback app.", region: "BOTH" }
        ] },
        { title: "LIVE TV & SPORTS", services: [
            { title: "Pluto TV", detail: "Free live channels and on-demand programming.", appId: "74519", region: "BOTH" },
            { title: "Plex", detail: "Free live TV channels and personal media.", appId: "13535", region: "BOTH" },
            { title: "YouTube", detail: "Official sports leagues, broadcasters and highlights.", appId: "837", region: "BOTH" }
        ] },
        { title: "PAID SERVICES", services: [
            { title: "Netflix", detail: "Subscription streaming. Install the official Roku channel.", region: "BOTH" },
            { title: "Disney+", detail: "Subscription streaming. Install the official Roku channel.", region: "BOTH" },
            { title: "Shudder", detail: "Subscription horror streaming. Check Roku channel availability in your region.", region: "BOTH" },
            { title: "Hulu", detail: "Subscription streaming. Primarily supported in the United States.", region: "US" },
            { title: "Viki", detail: "Asian drama and entertainment streaming. Check Roku channel availability.", region: "BOTH" },
            { title: "Max", detail: "Subscription streaming. Availability and branding vary by region.", region: "US" },
            { title: "Apple TV+", detail: "Subscription streaming. Install the official Apple TV channel.", region: "BOTH" },
            { title: "Prime Video", detail: "Subscription streaming. Install the official Prime Video channel.", region: "BOTH" },
            { title: "Paramount+", detail: "Subscription streaming. Availability varies by region.", region: "BOTH" },
            { title: "Crunchyroll", detail: "Official anime subscription service.", region: "BOTH" },
            { title: "MGM+", detail: "Subscription streaming. Check availability in your region.", region: "US" },
            { title: "Peacock", detail: "Subscription streaming. Primarily supported in the United States.", region: "US" },
            { title: "AMC+", detail: "Subscription streaming. Check availability in your region.", region: "US" }
        ] },
        { title: "APPS", services: [
            { title: "Tubi", detail: "Official Roku channel for free movies and TV.", appId: "41468", region: "BOTH" },
            { title: "Pluto TV", detail: "Official Roku channel for free live and on-demand TV.", appId: "74519", region: "BOTH" },
            { title: "Plex", detail: "Official Roku channel for streaming and personal media.", appId: "13535", region: "BOTH" },
            { title: "YouTube", detail: "Official Roku channel for video.", appId: "837", region: "BOTH" }
        ] }
    ]

    m.activeRegion = "CANADA"
    m.activeCategory = 0
    m.visibleServices = []
    m.regionButtons = m.top.findNode("regionButtons")
    m.categoryButtons = m.top.findNode("categoryButtons")
    m.serviceButtons = m.top.findNode("serviceButtons")
    m.searchBox = m.top.findNode("searchBox")
    m.sectionTitle = m.top.findNode("sectionTitle")
    m.sectionHint = m.top.findNode("sectionHint")
    m.detailTitle = m.top.findNode("detailTitle")
    m.detailText = m.top.findNode("detailText")
    m.actionButtons = m.top.findNode("actionButtons")
    m.pageButtons = m.top.findNode("pageButtons")
    m.pageIndex = 0
    m.pageSize = 4
    m.playerScreen = m.top.findNode("playerScreen")
    m.selectedService = invalid

    actionButton = CreateObject("roSGNode", "Button")
    actionButton.text = "OPEN / PLAY"
    actionButton.minWidth = 210
    actionButton.maxWidth = 230
    actionButton.height = 64
    m.actionButtons.appendChild(actionButton)
    m.actionButtons.buttonSelected = 0

    previousButton = CreateObject("roSGNode", "Button")
    previousButton.text = "PREVIOUS"
    previousButton.minWidth = 130
    previousButton.maxWidth = 150
    previousButton.height = 44
    m.pageButtons.appendChild(previousButton)
    nextButton = CreateObject("roSGNode", "Button")
    nextButton.text = "NEXT"
    nextButton.minWidth = 100
    nextButton.maxWidth = 120
    nextButton.height = 44
    m.pageButtons.appendChild(nextButton)

    for each region in m.regions
        button = CreateObject("roSGNode", "Button")
        button.text = region
        button.minWidth = 150
        button.maxWidth = 170
        button.height = 48
        m.regionButtons.appendChild(button)
    end for
    for each category in m.categories
        button = CreateObject("roSGNode", "Button")
        button.text = category.title
        button.minWidth = 170
        button.maxWidth = 185
        button.height = 58
        m.categoryButtons.appendChild(button)
    end for

    m.regionButtons.observeField("buttonSelected", "onRegionSelected")
    m.categoryButtons.observeField("buttonSelected", "onCategorySelected")
    m.serviceButtons.observeField("buttonSelected", "onServiceSelected")
    m.actionButtons.observeField("buttonSelected", "onActionSelected")
    m.playerScreen.observeField("closeRequested", "onPlayerClosed")
    m.searchBox.observeField("text", "onSearchChanged")
    m.regionButtons.buttonSelected = 0
    m.categoryButtons.buttonSelected = 0
    showCategory(0)
    m.regionButtons.setFocus(true)
end sub

sub onRegionSelected()
    index = m.regionButtons.buttonSelected
    if index = 0
        m.activeRegion = "CANADA"
    else
        m.activeRegion = "UNITED STATES"
    end if
    if m.searchBox.text <> invalid and m.searchBox.text <> ""
        onSearchChanged()
    else
        showCategory(m.activeCategory)
    end if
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

function serviceAvailable(service as Object) as Boolean
    if service.region = "BOTH" then return true
    return service.region = "US" and m.activeRegion = "UNITED STATES"
end function

sub onSearchChanged()
    m.selectedService = invalid
    m.detailTitle.text = "SELECT A SERVICE"
    m.detailText.text = "Choose a listing to see details and whether it can launch as a Roku channel."
    m.pageIndex = 0
    query = LCase(Trim(m.searchBox.text))
    if query = ""
        showCategory(m.activeCategory)
        return
    end if
    m.visibleServices = []
    for each category in m.categories
        for each service in category.services
            if serviceAvailable(service) and Instr(1, LCase(service.title + " " + service.detail + " " + category.title), query) > 0
                entry = { title: service.title, detail: service.detail, category: category.title }
                if service.DoesExist("appId") then entry.appId = service.appId
                if service.DoesExist("streamUrl") then entry.streamUrl = service.streamUrl
                if service.DoesExist("streamFormat") then entry.streamFormat = service.streamFormat
                m.visibleServices.Push(entry)
            end if
        end for
    end for
    m.sectionTitle.text = "SEARCH RESULTS"
    m.sectionHint.text = StrI(m.visibleServices.count()) + " matching services in " + m.activeRegion
    renderServices()
end sub

sub showCategory(index)
    m.selectedService = invalid
    m.pageIndex = 0
    category = m.categories[index]
    m.visibleServices = []
    for each service in category.services
        if serviceAvailable(service)
            entry = { title: service.title, detail: service.detail, category: category.title }
            if service.DoesExist("appId") then entry.appId = service.appId
            if service.DoesExist("streamUrl") then entry.streamUrl = service.streamUrl
            if service.DoesExist("streamFormat") then entry.streamFormat = service.streamFormat
            m.visibleServices.Push(entry)
        end if
    end for
    m.sectionTitle.text = category.title
    m.sectionHint.text = StrI(m.visibleServices.count()) + " services shown for " + m.activeRegion
    m.detailTitle.text = "SELECT A SERVICE"
    m.detailText.text = "Choose a listing to see details and whether it can launch as a Roku channel."
    renderServices()
end sub

sub renderServices()
    clearServiceButtons()
    if m.visibleServices.count() = 0
        m.sectionHint.text = "No matches in this region. Try another category or search."
        return
    end if

    pageCount = Int((m.visibleServices.count() + m.pageSize - 1) / m.pageSize)
    if m.pageIndex >= pageCount then m.pageIndex = pageCount - 1
    if m.pageIndex < 0 then m.pageIndex = 0
    firstIndex = m.pageIndex * m.pageSize
    lastIndex = firstIndex + m.pageSize - 1
    if lastIndex >= m.visibleServices.count() then lastIndex = m.visibleServices.count() - 1

    for index = firstIndex to lastIndex
        service = m.visibleServices[index]
        button = CreateObject("roSGNode", "Button")
        button.text = service.title
        button.minWidth = 190
        button.maxWidth = 220
        button.height = 76
        m.serviceButtons.appendChild(button)
    end for
    m.serviceButtons.buttonSelected = 0

    m.sectionHint.text = StrI(m.visibleServices.count()) + " services  •  page " + StrI(m.pageIndex + 1) + " of " + StrI(pageCount) + "  •  " + m.activeRegion
end sub

sub clearServiceButtons()
    while m.serviceButtons.getChildCount() > 0
        m.serviceButtons.removeChild(m.serviceButtons.getChild(0))
    end while
end sub

sub onServiceSelected()
    index = (m.pageIndex * m.pageSize) + m.serviceButtons.buttonSelected
    if index < 0 or index >= m.visibleServices.count() then return
    service = m.visibleServices[index]
    m.selectedService = service
    m.detailTitle.text = service.title + "  •  " + service.category
    m.detailText.text = service.detail
    if service.DoesExist("streamUrl")
        m.detailText.text = m.detailText.text + "  Select OPEN / PLAY to start this compatible stream."
    else if service.DoesExist("appId")
        m.detailText.text = m.detailText.text + "  Select OPEN / PLAY to launch its Roku channel."
    else
        m.detailText.text = m.detailText.text + "  No direct Roku playback or verified app launch is configured yet."
    end if
end sub

sub onActionSelected()
    if m.selectedService = invalid then
        m.detailText.text = "Select a service first."
        return
    end if

    if m.selectedService.DoesExist("streamUrl")
        m.playerScreen.closeRequested = false
        m.playerScreen.visible = true
        m.playerScreen.streamUrl = ""
        streamFormat = "hls"
        if m.selectedService.DoesExist("streamFormat") then streamFormat = m.selectedService.streamFormat
        m.playerScreen.streamTitle = m.selectedService.title
        m.playerScreen.streamFormat = streamFormat
        m.playerScreen.streamUrl = m.selectedService.streamUrl
    else if m.selectedService.DoesExist("appId")
        m.top.launchAppId = m.selectedService.appId
    else
        m.detailText.text = "This listing is directory-only right now. It needs an official Roku channel or a provider-authorized HLS/DASH/MP4 stream before playback can be enabled."
    end if
end sub

sub onPlayerClosed()
    if m.playerScreen.closeRequested <> true then return
    m.playerScreen.closeRequested = false
    m.serviceButtons.setFocus(true)
end sub

function onKeyEvent(key as String, press as Boolean) as Boolean
    if not press then return false
    if key = "down" and m.regionButtons.hasFocus()
        m.searchBox.setFocus(true)
        return true
    else if key = "up" and m.searchBox.hasFocus()
        m.regionButtons.setFocus(true)
        return true
    else if key = "down" and m.searchBox.hasFocus()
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
    else if key = "right" and m.serviceButtons.hasFocus()
        m.actionButtons.setFocus(true)
        return true
    else if key = "left" and m.serviceButtons.hasFocus()
        m.pageButtons.setFocus(true)
        return true
    else if key = "right" and m.pageButtons.hasFocus()
        m.serviceButtons.setFocus(true)
        return true
    else if key = "OK" and m.pageButtons.hasFocus()
        pageCount = Int((m.visibleServices.count() + m.pageSize - 1) / m.pageSize)
        if m.pageButtons.buttonSelected = 0
            if m.pageIndex > 0 then m.pageIndex = m.pageIndex - 1
        else
            if m.pageIndex < pageCount - 1 then m.pageIndex = m.pageIndex + 1
        end if
        renderServices()
        if m.serviceButtons.getChildCount() > 0 then m.serviceButtons.setFocus(true)
        return true
    else if key = "left" and m.actionButtons.hasFocus()
        m.serviceButtons.setFocus(true)
        return true
    else if key = "up" and m.actionButtons.hasFocus()
        m.serviceButtons.setFocus(true)
        return true
    end if
    return false
end function