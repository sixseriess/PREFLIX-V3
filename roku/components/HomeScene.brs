sub init()
    m.services = [
        { title: "TUBI", id: "41468" },
        { title: "PLUTO TV", id: "74519" },
        { title: "PLEX", id: "13535" },
        { title: "YOUTUBE", id: "837" },
        { title: "ROKU CHANNEL", id: "151908" }
    ]

    m.buttons = m.top.findNode("serviceButtons")
    m.status = m.top.findNode("status")

    for each service in m.services
        button = CreateObject("roSGNode", "Button")
        button.text = service.title
        button.minWidth = 190
        button.maxWidth = 210
        button.height = 86
        button.id = service.id
        m.buttons.appendChild(button)
    end for

    m.buttons.observeField("buttonSelected", "onServiceSelected")
    m.buttons.setFocus(true)
end sub

sub onServiceSelected()
    index = m.buttons.buttonSelected
    if index >= 0 and index < m.services.count()
        service = m.services[index]
        m.status.text = "Opening " + service.title + "..."
        m.top.launchAppId = service.id
    end if
end sub
