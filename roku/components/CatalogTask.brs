sub init()
    m.top.functionName = "loadCatalog"
end sub

' Network work stays on the Task thread. Only plain JSON text crosses back
' to the render thread; SceneGraph ContentNodes are created by the screen.
function requestCatalog(endpoint as String, apiKey as String) as Object
    url = endpoint + "?api_key=" + apiKey + "&language=en-US&page=1"

    transfer = CreateObject("roUrlTransfer")
    transfer.SetUrl(url)
    transfer.SetCertificatesFile("common:/certs/ca-bundle.crt")
    transfer.InitClientCertificates()
    transfer.SetConnectionTimeout(8)
    transfer.AddHeader("Accept", "application/json")

    response = transfer.GetToString()
    responseCode = transfer.GetResponseCode()

    if response = invalid or response = ""
        if responseCode > 0
            return { body: "", error: "TMDB returned HTTP " + StrI(responseCode) + "." }
        end if
        return { body: "", error: "Could not reach TMDB. Check the Roku internet connection, DNS, and date/time." }
    end if

    payload = ParseJson(response)
    if responseCode < 200 or responseCode >= 300
        message = "TMDB returned HTTP " + StrI(responseCode) + "."
        if payload <> invalid and payload.status_message <> invalid
            message = message + " " + payload.status_message
        end if
        if responseCode = 401
            message = message + " Verify the TMDB v3 API Key in the TMDB_API_KEY Actions secret."
        end if
        return { body: "", error: message }
    end if

    if payload = invalid
        return { body: "", error: "TMDB responded, but its JSON could not be parsed." }
    end if
    if payload.results = invalid
        message = "TMDB response did not contain a results list."
        if payload.status_message <> invalid then message = message + " " + payload.status_message
        return { body: "", error: message }
    end if

    return { body: FormatJson(payload.results), error: "" }
end function

function loadCatalog() as Void
    apiKey = Trim(m.top.apiKey)
    mode = LCase(Trim(m.top.mode))

    if apiKey = "" or apiKey = "YOUR_TMDB_API_KEY"
        m.top.errorMessage = "TMDB key is missing from this package. Check the TMDB_API_KEY Actions secret."
        return
    end if

    endpoint = "https://api.themoviedb.org/3/trending/all/week"
    if mode = "movies" then endpoint = "https://api.themoviedb.org/3/movie/popular"
    if mode = "shows" then endpoint = "https://api.themoviedb.org/3/tv/popular"
    if mode = "toprated" then endpoint = "https://api.themoviedb.org/3/movie/top_rated"

    result = requestCatalog(endpoint, apiKey)
    if result.error <> ""
        m.top.errorMessage = result.error
        return
    end if

    m.top.errorMessage = ""
    m.top.resultJson = result.body
end function
