sub init()
    m.video = m.top.findNode("video")
    m.playerTitle = m.top.findNode("playerTitle")
    m.playerStatus = m.top.findNode("playerStatus")
    m.top.closeRequested = false
    m.top.observeField("streamUrl", "onStreamChanged")
    m.video.observeField("state", "onVideoStateChanged")
    m.video.observeField("errorCode", "onVideoError")
end sub

sub onStreamChanged()
    streamUrl = m.top.streamUrl
    if streamUrl = invalid then return
    if streamUrl.Trim() = "" then return

    streamFormat = LCase(m.top.streamFormat.Trim())
    if streamFormat <> "hls" and streamFormat <> "dash" and streamFormat <> "mp4" and streamFormat <> "mkv" and streamFormat <> "ism"
        m.playerStatus.text = "Unsupported stream format. Use HLS, DASH, MP4, MKV or ISM."
        return
    end if

    m.playerTitle.text = m.top.streamTitle
    m.playerStatus.text = "Connecting to stream..."
    content = CreateObject("roSGNode", "ContentNode")
    content.url = streamUrl
    content.streamformat = streamFormat
    m.video.content = content
    m.top.visible = true
    m.top.setFocus(true)
    m.video.control = "play"
end sub

sub onVideoStateChanged()
    state = m.video.state
    if state = "buffering"
        m.playerStatus.text = "Buffering..."
    else if state = "playing"
        m.playerStatus.text = "Now playing"
    else if state = "paused"
        m.playerStatus.text = "Paused"
    else if state = "finished"
        m.playerStatus.text = "Playback finished. Press BACK to return."
    else if state = "error"
        m.playerStatus.text = "This stream could not be played on this Roku device."
    end if
end sub

sub onVideoError()
    if m.video.errorCode <> invalid and m.video.errorCode <> 0
        m.playerStatus.text = "Playback error " + StrI(m.video.errorCode) + ". The source may be unsupported or unavailable."
    end if
end sub

function onKeyEvent(key as String, press as Boolean) as Boolean
    if not press then return false
    if key = "back"
        m.video.control = "stop"
        m.video.content = invalid
        m.top.visible = false
        m.top.streamUrl = ""
        m.top.closeRequested = true
        return true
    end if
    return false
end function