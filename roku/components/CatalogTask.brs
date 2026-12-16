sub init()
    m.top.functionName = "loadCatalog"
end sub

' This function runs on the SceneGraph Task thread, never on the render/UI thread.
' Use a single bounded synchronous transfer here: no roMessagePort wait loop,
' no callback into the screen, and no UI work from this thread.
function requestCatalog(endpoint as String, apiKey as String) as Object
    url = endpoint + "?api_key=" + apiKey + "&language=en-US&page=1"

    transfer = CreateObject("roUrlTransfer")
    transfer.SetUrl(url)
    transfer.SetCertificatesFile("common:/certs/ca-bundle.crt")
    transfer.InitClientCertificates()
    transfer.SetConnectionTimeout(8)
    transfer.SetMinimumTransferRate(1, 10)
    transfer.AddHeader("Accept", "application/json")

    response = transfer.GetToString()
    responseCode = transfer.GetResponseCode()

    if response = invalid or response = ""
        if responseCode > 0
            return { results: invalid, error: "TMDB returned HTTP " + StrI(responseCode) + "." }
        end if
        return { results: invalid, error: "Could not reach TMDB. Check the Roku internet connection, DNS, and date/time." }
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
        return { results: invalid, error: message }
    end if

    if payload = invalid
        return { results: invalid, error: "TMDB responded, but its JSON could not be parsed." }
    end if
    if payload.results = invalid
        message = "TMDB response did not contain a results list."
        if payload.status_message <> invalid then message = message + " " + payload.status_message
        return { results: invalid, error: message }
    end if

    return { results: payload.results, error: "" }
end function

function loadCatalog() as Void
    apiKey = Trim(m.top.apiKey)
    if apiKey = "" or apiKey = "YOUR_TMDB_API_KEY"
        m.top.errorMessage = "TMDB key is missing from this package. Check the TMDB_API_KEY Actions secret."
        m.top.results = []
        return
    end if

    mode = LCase(Trim(m.top.mode))
    endpoint = "https://api.themoviedb.org/3/trending/all/week"
    if mode = "movies" then endpoint = "https://api.themoviedb.org/3/movie/popular"
    if mode = "shows" then endpoint = "https://api.themoviedb.org/3/tv/popular"
    if mode = "toprated" then endpoint = "https://api.themoviedb.org/3/movie/top_rated"

    result = requestCatalog(endpoint, apiKey)
    if result.results = invalid
        m.top.errorMessage = result.error
        m.top.results = []
    else
        m.top.errorMessage = ""
        m.top.results = result.results
    end if
end function
