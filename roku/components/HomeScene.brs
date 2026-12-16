sub init()
    m.services = [
        { id: "tubi", title: "Tubi", url: "https://tubitv.com/" },
        { id: "pluto", title: "Pluto TV", url: "https://pluto.tv/" },
        { id: "plex", title: "Plex", url: "https://www.plex.tv/" },
        { id: "youtube", title: "YouTube", url: "https://www.youtube.com/tv" },
        { id: "cbc", title: "CBC Gem", url: "https://gem.cbc.ca/" }
    ]
    m.index = 0
    m.cards = []
    for each service in m.services
        card = m.top.findNode(service.id)
        card.uri = ""
        card.loadDisplayMode = "scaleToFit"
        card.focusable = true
        card.opacity = 1.0
        card.blendColor = "0x202A3AFF"
        card.observeField("focusedChild", "onFocusChanged")
        m.cards.push(card)
    end for
    m.cards[0].setFocus(true)
    updateFocus()
end sub

sub onFocusChanged()
    updateFocus()
end sub

sub updateFocus()
    for i = 0 to m.cards.count() - 1
        if i = m.index
            m.cards[i].scale = [1.06, 1.06]
        else
            m.cards[i].scale = [1.0, 1.0]
        end if
    end for
end sub

function onKeyEvent(key as String, press as Boolean) as Boolean
    if not press then return false
    if key = "right" and m.index < m.cards.count() - 1
        m.index = m.index + 1
        m.cards[m.index].setFocus(true)
        updateFocus()
        return true
    else if key = "left" and m.index > 0
        m.index = m.index - 1
        m.cards[m.index].setFocus(true)
        updateFocus()
        return true
    else if key = "OK"
        ' Launching arbitrary web URLs is not supported as a general Roku channel action.
        ' Use a Roku-supported deep link or an installed channel integration here.
        m.top.findNode("status").text = m.services[m.index].title + " selected"
        return true
    end if
    return false
end function
