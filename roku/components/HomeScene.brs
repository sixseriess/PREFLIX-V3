sub init()
    m.services = [
        { title: "TUBI", url: "https://tubitv.com/" },
        { title: "PLUTO TV", url: "https://pluto.tv/" },
        { title: "PLEX", url: "https://www.plex.tv/" },
        { title: "YOUTUBE", url: "https://www.youtube.com/tv" },
        { title: "CBC GEM", url: "https://gem.cbc.ca/" }
    ]
    m.buttons = m.top.findNode("serviceButtons")
    m.status = m.top.findNode("status")
    for each service in m.services
        button = CreateObject("roSGNode", "Button")
        button.text = service.title
        button.minWidth = 260
        button.maxWidth = 300
        button.height = 112
        m.buttons.appendChild(button)
    end for
    m.buttons.observeField("buttonSelected", "onServiceSelected")
    m.buttons.setFocus(true)
end sub

sub onServiceSelected()
    index = m.buttons.buttonSelected
    if index >= 0 and index < m.services.count()
        m.status.text = m.services[index].title + " selected"
        ' A service launch needs a supported Roku deep link or partner integration.
    end if
end sub
