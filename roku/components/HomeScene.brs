sub init()
    m.regions = ["CANADA", "UNITED STATES"]
    directoryNote = "TBCPL directory listing only. No verified Roku app or authorized direct stream is configured."
    m.categories = [
        { title: "MOVIES & SHOWS", services: [
            { title: "1Waves (1waves.gd)", detail: directoryNote, region: "BOTH" },
            { title: "1Flow (1flow.st)", detail: directoryNote, region: "BOTH" },
            { title: "1Tube (1tube.org)", detail: directoryNote, region: "BOTH" },
            { title: "MeowTV (meowtv.ru)", detail: directoryNote, region: "BOTH" },
            { title: "Cinelite (cinelite.st)", detail: directoryNote, region: "BOTH" },
            { title: "rivo (rivo.st)", detail: directoryNote, region: "BOTH" },
            { title: "RiveStream (rivestream.app)", detail: directoryNote, region: "BOTH" },
            { title: "FlickyStream (flickystream.mov)", detail: directoryNote, region: "BOTH" },
            { title: "CinemaBZ (pinoycinema.net)", detail: directoryNote, region: "BOTH" },
            { title: "primeflix (primeflix.to)", detail: directoryNote, region: "BOTH" },
            { title: "Nepu (nepu.cc)", detail: directoryNote, region: "BOTH" },
            { title: "flixgaze (flixgaze.com)", detail: directoryNote, region: "BOTH" },
            { title: "Movy (movy.sx)", detail: directoryNote, region: "BOTH" },
            { title: "Cinejoy (cinejoy.pk)", detail: directoryNote, region: "BOTH" },
            { title: "HollyMovieHD (hollymoviehd.cc)", detail: directoryNote, region: "BOTH" },
            { title: "LeMovie (lemovie.site)", detail: directoryNote, region: "BOTH" },
            { title: "onlyflix (onlyflix.to)", detail: directoryNote, region: "BOTH" },
            { title: "bingr (bingr.st)", detail: directoryNote, region: "BOTH" },
            { title: "popcornmovies (popcornmovies.st)", detail: directoryNote, region: "BOTH" },
            { title: "lookmovie2 (lookmovie2.to)", detail: directoryNote, region: "BOTH" },
            { title: "Dulo (dulo.mov)", detail: directoryNote, region: "BOTH" },
            { title: "StreamingUnity (streamingunity.day)", detail: directoryNote, region: "BOTH" },
            { title: "netplayz (netplayz.top)", detail: directoryNote, region: "BOTH" },
            { title: "atlantic (atlantic.bz)", detail: directoryNote, region: "BOTH" }
        ] },
        { title: "ANIME", services: [
            { title: "ReAnime (reanime.cz)", detail: directoryNote, region: "BOTH" },
            { title: "animepahe (animepahe.pw)", detail: directoryNote, region: "BOTH" },
            { title: "Anikoto (anikototv.bz)", detail: directoryNote, region: "BOTH" },
            { title: "Enma (enma.lol)", detail: directoryNote, region: "BOTH" },
            { title: "Miruro (miruro.to)", detail: directoryNote, region: "BOTH" },
            { title: "anipm (ani.pm)", detail: directoryNote, region: "BOTH" },
            { title: "anidream (anidream.to)", detail: directoryNote, region: "BOTH" },
            { title: "gotaku (gotaku.to)", detail: directoryNote, region: "BOTH" },
            { title: "AnimeNexus (anime.nexus)", detail: directoryNote, region: "BOTH" },
            { title: "Anikage (anikage.cc)", detail: directoryNote, region: "BOTH" },
            { title: "AniDap (anidap.lol)", detail: directoryNote, region: "BOTH" },
            { title: "jjba (jjba.lol)", detail: directoryNote, region: "BOTH" },
            { title: "Aniflix (aniflix.uno)", detail: directoryNote, region: "BOTH" },
            { title: "Animex (animex.one)", detail: directoryNote, region: "BOTH" },
            { title: "Anistream (anistream.one)", detail: directoryNote, region: "BOTH" },
            { title: "KickAssAnime (kaa.lt)", detail: directoryNote, region: "BOTH" },
            { title: "AniClover (aniclover.cc)", detail: directoryNote, region: "BOTH" },
            { title: "Justanime (justanime.to)", detail: directoryNote, region: "BOTH" },
            { title: "AniWave (aniwave.ms)", detail: directoryNote, region: "BOTH" },
            { title: "Animeheaven (animeheaven.me)", detail: directoryNote, region: "BOTH" },
            { title: "Anitaku (anitaku.io)", detail: directoryNote, region: "BOTH" },
            { title: "Lunar (lunarx.cz)", detail: directoryNote, region: "BOTH" },
            { title: "FAnime (fanime.tv)", detail: directoryNote, region: "BOTH" }
        ] },
        { title: "MANGA", services: [
            { title: "MangaBall (mangaball.net)", detail: directoryNote, region: "BOTH" },
            { title: "Atsu (atsu.moe)", detail: directoryNote, region: "BOTH" },
            { title: "Onisaga (onisaga.com)", detail: directoryNote, region: "BOTH" },
            { title: "Kagane (kagane.org)", detail: directoryNote, region: "BOTH" },
            { title: "AquaManga (aquareader.org)", detail: directoryNote, region: "BOTH" },
            { title: "Comick (comick.dev)", detail: directoryNote, region: "BOTH" },
            { title: "Comix (comix.to)", detail: directoryNote, region: "BOTH" },
            { title: "MangaDot (mangadot.net)", detail: directoryNote, region: "BOTH" },
            { title: "MangaBuddy (mangabuddy1.co.uk)", detail: directoryNote, region: "BOTH" },
            { title: "Qtoon (qtoon.org)", detail: directoryNote, region: "BOTH" },
            { title: "SpecterScans (specterscans.com)", detail: directoryNote, region: "BOTH" },
            { title: "Mangago (mangago.me)", detail: directoryNote, region: "BOTH" },
            { title: "MangaFire (mangafire.to)", detail: directoryNote, region: "BOTH" },
            { title: "AllManga (allmanga.to)", detail: directoryNote, region: "BOTH" },
            { title: "MangaKakalot (mangagoku.com)", detail: directoryNote, region: "BOTH" },
            { title: "AsuraComic (asurascans.com)", detail: directoryNote, region: "BOTH" },
            { title: "batcave (batcave.biz)", detail: directoryNote, region: "BOTH" },
            { title: "ReadComicOnline (readcomicsonline.ru)", detail: directoryNote, region: "BOTH" },
            { title: "MangaHub (mangahub.io)", detail: directoryNote, region: "BOTH" },
            { title: "WeebCentral (weebcentral.com)", detail: directoryNote, region: "BOTH" },
            { title: "MangaKatana (mangakatana.com)", detail: directoryNote, region: "BOTH" },
            { title: "AnimeZ (mgread.io)", detail: directoryNote, region: "BOTH" },
            { title: "Mangaxo (mangaxo.com)", detail: directoryNote, region: "BOTH" },
            { title: "AllManga (allmanga.to)", detail: directoryNote, region: "BOTH" },
            { title: "King of Shojo (kingofshojo.com)", detail: directoryNote, region: "BOTH" }
        ] },
        { title: "LIVE TV & SPORTS", services: [
            { title: "DaddyLive (dlstreams.pk)", detail: directoryNote, region: "BOTH" },
            { title: "DAMITV (ondemand.st)", detail: directoryNote, region: "BOTH" },
            { title: "Streamed.PK (streamed.pk)", detail: directoryNote, region: "BOTH" },
            { title: "Sport+ (en97.sportplus.watch)", detail: directoryNote, region: "BOTH" },
            { title: "TheTvApp (new.thetvapp.plus)", detail: directoryNote, region: "BOTH" },
            { title: "NTVStream (ntv.cx)", detail: directoryNote, region: "BOTH" },
            { title: "PublicIPTV (publiciptv.com)", detail: directoryNote, region: "BOTH" },
            { title: "StreamKing (streamking.cx)", detail: directoryNote, region: "BOTH" },
            { title: "iStreamEast (streameast.cool)", detail: directoryNote, region: "BOTH" },
            { title: "SportSurge (v2.sportsurge.net)", detail: directoryNote, region: "BOTH" },
            { title: "TV Garden (famelack.com)", detail: directoryNote, region: "BOTH" },
            { title: "RiveStream Sports (rivestream.app)", detail: directoryNote, region: "BOTH" },
            { title: "Sportsbite (sportsbite.org)", detail: directoryNote, region: "BOTH" },
            { title: "Stmify (stmify.com)", detail: directoryNote, region: "BOTH" },
            { title: "ppv.to (ppv.st)", detail: directoryNote, region: "BOTH" },
            { title: "goalzen (goalzen.site)", detail: directoryNote, region: "BOTH" },
            { title: "fifstream1 (fifstream1.gt.tc)", detail: directoryNote, region: "BOTH" },
            { title: "freetvgarden (freetvgarden.com)", detail: directoryNote, region: "BOTH" }
        ] },
        { title: "PAID SERVICES", services: [
            { title: "Disney+ (disneyplus.com)", detail: "Official Roku app. Sign in with your Disney+ account.", appId: "291097", region: "BOTH" },
            { title: "Shudder (watch.shudder.com)", detail: "Official subscription service. No verified Roku launch mapping configured.", region: "BOTH" },
            { title: "Hulu (auth.hulu.com)", detail: "Official Roku app. US availability; sign in with your Hulu account.", appId: "2285", region: "US" },
            { title: "Netflix (netflix.com)", detail: "Official Roku app. Sign in with your Netflix account.", appId: "12", region: "BOTH" },
            { title: "Viki (viki.com)", detail: "Official subscription service. No verified Roku launch mapping configured.", region: "BOTH" },
            { title: "MAX (hbomax.com)", detail: "Official Max Roku app. US availability; sign in with your account.", appId: "61322", region: "US" },
            { title: "Apple TV+ (tv.apple.com)", detail: "Official Apple TV Roku app. Sign in with your Apple Account.", appId: "551012", region: "BOTH" },
            { title: "Amazon Prime (amazon.com)", detail: "Official Prime Video Roku app. Sign in with your Amazon account.", appId: "13", region: "BOTH" },
            { title: "Paramount+ (paramountplus.com)", detail: "Official Paramount+ Roku app. Sign in with your account.", appId: "31440", region: "BOTH" },
            { title: "Crunchyroll (sso.crunchyroll.com)", detail: "Open The Roku Channel and find the Crunchyroll subscription. US only; a Crunchyroll Premium subscription through Roku is required.", appId: "151908", region: "US" },
            { title: "MGM+ (mgmplus.com)", detail: "Official subscription service; availability is region-limited.", region: "US" },
            { title: "Peacock (peacocktv.com)", detail: "Official Peacock Roku app. US availability; sign in with your account.", appId: "593099", region: "US" },
            { title: "AMC+ (amcplus.com)", detail: "Official subscription service; availability is region-limited.", region: "US" }
        ] },
        { title: "APPS", services: [
            { title: "VyseTV (vysetv.cc)", detail: directoryNote, region: "BOTH" },
            { title: "BeeTV (beetvs.com.co)", detail: directoryNote, region: "BOTH" },
            { title: "HDO Box (hdobox.net)", detail: directoryNote, region: "BOTH" },
            { title: "MovieBox (moviesbox.com.co)", detail: directoryNote, region: "BOTH" },
            { title: "NetMirror (netmirror.gg)", detail: directoryNote, region: "BOTH" },
            { title: "PikaShow (pikashowtv.in)", detail: directoryNote, region: "BOTH" },
            { title: "MobiFlix (mobiflix.net)", detail: directoryNote, region: "BOTH" },
            { title: "YouCine (down-master-speed.xyz)", detail: directoryNote, region: "BOTH" },
            { title: "PlayFy (playfy.live)", detail: directoryNote, region: "BOTH" },
            { title: "The Roku Channel — Official Roku channel", detail: "Free, ad-supported movies, shows and live channels in Canada and the US.", appId: "151908", region: "BOTH" },
            { title: "Tubi — Official Roku channel", detail: "Free, ad-supported movies and television.", appId: "41468", region: "BOTH" },            { title: "Pluto TV — Official Roku channel", detail: "Free live channels and on-demand entertainment.", appId: "74519", region: "BOTH" },
            { title: "Plex — Official Roku channel", detail: "Free streaming, live channels and your personal media.", appId: "13535", region: "BOTH" },
            { title: "YouTube — Official Roku channel", detail: "Official videos, studios and broadcaster channels.", appId: "837", region: "BOTH" }
        ] }
    ]

    m.activeRegion = "CANADA"
    m.activeCategory = 0
    m.visibleServices = []
    m.regionButtons = m.top.findNode("regionButtons")
    m.catalogButtons = m.top.findNode("catalogButtons")
    m.catalogScreen = m.top.findNode("catalogScreen")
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
    m.providerScreen = m.top.findNode("providerScreen")
    m.selectedService = invalid
    m.homeTask = m.top.findNode("homeCatalogTask")
    m.homeGrid = m.top.findNode("homePosterGrid")
    m.homeStatus = m.top.findNode("homeCatalogStatus")
    m.homeTask.observeField("results", "onHomeResults")
    m.homeTask.observeField("errorMessage", "onHomeError")
    m.homeTask.apiKey = getCatalogApiKey()
    m.homeTask.mode = "home"
    m.homeTask.control = "RUN"

    actionButton = CreateObject("roSGNode", "NavButton")
    actionButton.text = "OPEN / PLAY"
    actionButton.minWidth = 210
    actionButton.maxWidth = 230
    actionButton.height = 64
    m.actionButtons.appendChild(actionButton)
    m.actionButtons.buttonSelected = 0

    previousButton = CreateObject("roSGNode", "NavButton")
    previousButton.text = "PREVIOUS"
    previousButton.minWidth = 130
    previousButton.maxWidth = 150
    previousButton.height = 44
    m.pageButtons.appendChild(previousButton)
    nextButton = CreateObject("roSGNode", "NavButton")
    nextButton.text = "NEXT"
    nextButton.minWidth = 100
    nextButton.maxWidth = 120
    nextButton.height = 44
    m.pageButtons.appendChild(nextButton)

    for each region in m.regions
        button = CreateObject("roSGNode", "NavButton")
        button.text = region
        button.minWidth = 150
        button.maxWidth = 170
        button.height = 48
        button.downFocusTarget = "catalogButtons"
        m.regionButtons.appendChild(button)
    end for
    navLabels = ["MOVIES", "ANIME", "MANGA", "LIVE TV", "PAID", "APPS"]
    for categoryIndex = 0 to m.categories.count() - 1
        category = m.categories[categoryIndex]
        button = CreateObject("roSGNode", "NavButton")
        button.text = navLabels[categoryIndex]
        button.minWidth = 88
        button.maxWidth = 102
        button.height = 44
        button.downFocusTarget = "serviceButtons"
        m.categoryButtons.appendChild(button)
    end for

    catalogButton = CreateObject("roSGNode", "NavButton")
    catalogButton.text = "DISCOVER"
    catalogButton.minWidth = 170
    catalogButton.maxWidth = 190
    catalogButton.height = 48
    catalogButton.downFocusTarget = "searchBox"
    m.catalogButtons.appendChild(catalogButton)

    m.regionButtons.observeField("buttonSelected", "onRegionSelected")
    m.catalogButtons.observeField("buttonSelected", "onCatalogSelected")
    m.catalogScreen.observeField("closeRequested", "onCatalogClosed")
    m.categoryButtons.observeField("buttonSelected", "onCategorySelected")
    m.serviceButtons.observeField("buttonSelected", "onServiceSelected")
    m.actionButtons.observeField("buttonSelected", "onActionSelected")
    m.playerScreen.observeField("closeRequested", "onPlayerClosed")
    m.providerScreen.observeField("closeRequested", "onProviderClosed")
    m.providerScreen.observeField("actionRequested", "onProviderActionRequested")
    m.searchBox.observeField("text", "onSearchChanged")
    m.regionButtons.buttonSelected = 0
    m.categoryButtons.buttonSelected = 0
    showCategory(0)
    m.categoryButtons.setFocus(true)
end sub

sub onCatalogSelected()
    m.catalogScreen.closeRequested = false
    m.catalogScreen.visible = true
    m.catalogScreen.setFocus(true)
end sub

sub onCatalogClosed()
    if m.catalogScreen.closeRequested <> true then return
    m.catalogScreen.closeRequested = false
    m.catalogButtons.setFocus(true)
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
        button = CreateObject("roSGNode", "NavButton")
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

    m.providerScreen.closeRequested = false
    m.providerScreen.actionRequested = false
    m.providerScreen.serviceTitle = m.selectedService.title
    m.providerScreen.serviceCategory = m.selectedService.category
    m.providerScreen.serviceDescription = m.selectedService.detail

    if m.selectedService.DoesExist("streamUrl")
        m.providerScreen.integrationStatus = "A compatible provider stream is configured. Select PLAY to open the PREFLIX TV player."
        m.providerScreen.actionLabel = "PLAY"
        m.providerScreen.actionEnabled = true
    else if m.selectedService.DoesExist("appId")
        m.providerScreen.integrationStatus = "An official Roku channel shortcut is configured. The provider's own Roku app handles sign-in and playback."
        m.providerScreen.actionLabel = "OPEN ROKU APP"
        m.providerScreen.actionEnabled = true
    else
        m.providerScreen.integrationStatus = "This provider does not have a verified Roku content feed, official channel mapping, or authorized direct stream configured yet. This app space is ready for a provider integration; it will not pretend the website itself is playable."
        m.providerScreen.actionLabel = "NOT AVAILABLE YET"
        m.providerScreen.actionEnabled = false
    end if

    m.providerScreen.visible = true
    m.providerScreen.setFocus(true)
end sub

sub onProviderActionRequested()
    if m.providerScreen.actionRequested <> true then return
    m.providerScreen.actionRequested = false

    if m.selectedService = invalid then return
    if m.selectedService.DoesExist("streamUrl")
        m.providerScreen.visible = false
        m.playerScreen.closeRequested = false
        m.playerScreen.visible = true
        m.playerScreen.streamUrl = ""
        streamFormat = "hls"
        if m.selectedService.DoesExist("streamFormat") then streamFormat = m.selectedService.streamFormat
        m.playerScreen.streamTitle = m.selectedService.title
        m.playerScreen.streamFormat = streamFormat
        m.playerScreen.streamUrl = m.selectedService.streamUrl
    else if m.selectedService.DoesExist("appId")
        m.providerScreen.visible = false
        m.top.launchAppId = m.selectedService.appId
    end if
end sub

sub onProviderClosed()
    if m.providerScreen.closeRequested <> true then return
    m.providerScreen.closeRequested = false
    m.serviceButtons.setFocus(true)
end sub

sub onPlayerClosed()
    if m.playerScreen.closeRequested <> true then return
    m.playerScreen.closeRequested = false
    m.serviceButtons.setFocus(true)
end sub

function onKeyEvent(key as String, press as Boolean) as Boolean
    if not press then return false
    if key = "down" and m.regionButtons.isInFocusChain()
        m.catalogButtons.setFocus(true)
        return true
    else if key = "up" and m.searchBox.isInFocusChain()
        m.regionButtons.setFocus(true)
        return true
    else if key = "left" and m.regionButtons.isInFocusChain()
        m.catalogButtons.setFocus(true)
        return true
    else if key = "right" and m.catalogButtons.isInFocusChain()
        m.regionButtons.setFocus(true)
        return true
    else if key = "down" and m.catalogButtons.isInFocusChain()
        m.searchBox.setFocus(true)
        return true
    else if key = "up" and m.searchBox.isInFocusChain()
        m.catalogButtons.setFocus(true)
        return true
    else if key = "down" and m.searchBox.isInFocusChain()
        m.categoryButtons.setFocus(true)
        return true
    else if key = "up" and m.categoryButtons.isInFocusChain()
        m.searchBox.setFocus(true)
        return true
    else if key = "down" and m.categoryButtons.isInFocusChain()
        if m.serviceButtons.getChildCount() > 0
            m.serviceButtons.setFocus(true)
            return true
        end if
    else if key = "up" and m.serviceButtons.isInFocusChain()
        m.categoryButtons.setFocus(true)
        return true
    else if key = "right" and m.serviceButtons.isInFocusChain()
        m.actionButtons.setFocus(true)
        return true
    else if key = "left" and m.serviceButtons.isInFocusChain()
        m.pageButtons.setFocus(true)
        return true
    else if key = "right" and m.pageButtons.isInFocusChain()
        m.serviceButtons.setFocus(true)
        return true
    else if key = "OK" and m.pageButtons.isInFocusChain()
        pageCount = Int((m.visibleServices.count() + m.pageSize - 1) / m.pageSize)
        if m.pageButtons.buttonSelected = 0
            if m.pageIndex > 0 then m.pageIndex = m.pageIndex - 1
        else
            if m.pageIndex < pageCount - 1 then m.pageIndex = m.pageIndex + 1
        end if
        renderServices()
        if m.serviceButtons.getChildCount() > 0 then m.serviceButtons.setFocus(true)
        return true
    else if key = "left" and m.actionButtons.isInFocusChain()
        m.serviceButtons.setFocus(true)
        return true
    else if key = "up" and m.actionButtons.isInFocusChain()
        m.serviceButtons.setFocus(true)
        return true
    end if
    return false
end function
sub onHomeResults()
    items = m.homeTask.results
    root = CreateObject("roSGNode", "ContentNode")
    kinds = ["TRENDING NOW", "POPULAR MOVIES", "POPULAR TV SHOWS"]
    for k = 0 to 2
        section = root.CreateChild("ContentNode")
        section.contentType = "SECTION"
        section.title = kinds[k]
        for each item in items
            include = false
            if k = 0 then include = true
            if k = 1 and item.home_type = "movie" then include = true
            if k = 2 and item.home_type = "tv" then include = true
            if include and item.poster_path <> invalid and item.poster_path <> ""
                poster = section.CreateChild("ContentNode")
                if item.title <> invalid then poster.title = item.title
                if item.name <> invalid then poster.title = item.name
                poster.shortDescriptionLine1 = poster.title
                poster.hdPosterUrl = "https://image.tmdb.org/t/p/w342" + item.poster_path
                if item.overview <> invalid then poster.description = item.overview
                if item.release_date <> invalid then poster.shortDescriptionLine2 = Left(item.release_date, 4)
                if item.first_air_date <> invalid then poster.shortDescriptionLine2 = Left(item.first_air_date, 4)
            end if
        end for
    end for
    m.homeGrid.content = root
    m.homeStatus.text = "TRENDING  •  POPULAR MOVIES  •  POPULAR TV"
end sub

sub onHomeError()
    if m.homeTask.errorMessage <> invalid and m.homeTask.errorMessage <> ""
        m.homeStatus.text = m.homeTask.errorMessage
    end if
end sub
