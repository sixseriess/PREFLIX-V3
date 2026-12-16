sub init()
    m.top.functionName = "loadCatalog"
end sub

function requestCatalog(endpoint as String, apiKey as String) as Object
    url = endpoint + "?api_key=" + apiKey + "&language=en-US&page=1"
    transfer = CreateObject("roUrlTransfer")
    port = CreateObject("roMessagePort")
    transfer.SetUrl(url)
    transfer.SetCertificatesFile("common:/certs/ca-bundle.crt")
    transfer.InitClientCertificates()
    transfer.SetMessagePort(port)
    transfer.AddHeader("Accept", "application/json")
    transfer.SetConnectionTimeout(10000)

    ' Run the HTTP request asynchronously and cap the wait. A slow TMDB
    ' response must never leave Discover waiting forever.
    if not transfer.AsyncGetToString()
        return { results: invalid, error: "Roku could not start the TMDB request. Check the device internet connection." }
    end if

    event = wait(20000, port)
    if event = invalid
        transfer.AsyncCancel()
        return { results: invalid, error: "TMDB timed out after 20 seconds. Check Roku internet/DNS, then try another category." }
    end if

    response = event.GetString()
    responseCode = transfer.GetResponseCode()

    if response = invalid or response = ""
        if responseCode > 0
            return { results: invalid, error: "TMDB connection returned HTTP " + StrI(responseCode) + "." }
        end if
        return { results: invalid, error: "Roku could not reach TMDB. Check the Roku internet connection, DNS, and date/time settings." }
    end if

    payload = ParseJson(response)
    if responseCode < 200 or responseCode >= 300
        message = "TMDB returned HTTP " + StrI(responseCode) + "."
        if payload <> invalid and payload.status_message <> invalid
            message = message + " " + payload.status_message
        end if
        if responseCode = 401
            message = message + " The v3 API Key was rejected; verify the TMDB_API_KEY secret."
        end if
        return { results: invalid, error: message }
    end if

    if payload = invalid
        return { results: invalid, error: "TMDB responded, but Roku could not parse its JSON response." }
    end if
    if payload.results = invalid
        message = "TMDB responded without a results list."
        if payload.status_message <> invalid then message = message + " " + payload.status_message
        return { results: invalid, error: message }
    end if

    return { results: payload.results, error: "" }
end function

function loadCatalog() as Void
    apiKey = Trim(m.top.apiKey)
    if apiKey = "" or apiKey = "YOUR_TMDB_API_KEY"
        m.top.errorMessage = "TMDB key is missing from this package. Confirm the TMDB_API_KEY Actions secret, then rebuild."
        m.top.results = []
        return
    end if

    mode = LCase(Trim(m.top.mode))
    endpoint = "https://api.themoviedb.org/3/trending/all/week"
    if mode = "movies" then endpoint = "https://api.themoviedb.org/3/movie/popular"
    if mode = "shows" then endpoint = "https://api.themoviedb.org/3/tv/popular"
    if mode = "toprated" then endpoint = "https://api.themoviedb.org/3/movie/top_rated"

    response = requestCatalog(endpoint, apiKey)
    if response.results = invalid
        m.top.errorMessage = response.error
        m.top.results = []
    else
        m.top.errorMessage = ""
        m.top.results = response.results
    end if
end function
