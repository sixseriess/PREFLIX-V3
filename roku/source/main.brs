sub Main()
    screen = CreateObject("roSGScreen")
    port = CreateObject("roMessagePort")
    screen.SetMessagePort(port)

    scene = screen.CreateScene("HomeScene")
    scene.observeField("launchAppId", port)
    screen.Show()

    appManager = CreateObject("roAppManager")

    while true
        msg = wait(0, port)
        if type(msg) = "roSGScreenEvent" and msg.IsScreenClosed()
            return
        else if type(msg) = "roSGNodeEvent" and msg.GetField() = "launchAppId"
            channelId = msg.GetData()
            if channelId <> invalid and channelId <> ""
                appManager.LaunchApp(channelId, {})
            end if
        end if
    end while
end sub
