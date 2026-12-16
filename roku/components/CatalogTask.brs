sub init()
    m.top.functionName = "loadCatalog"
end sub

function requestCatalog(endpoint as String, apiKey as String) as Object
    url = endpoint + "?api_key=" + apiKey + "&language=en-US&page=1"
    transfer = CreateObject("roUrlTransfer")
    transfer.SetUrl(url)
    transfer.SetCertificatesFile("common:/certs/ca-bundle.crt")
    transfer.InitClientCertificates()
    transfer.AddHeader("Accept", "application/json")
    response = transfer.GetToString()
    if response = invalid or response = "" then return invalid
    payload = ParseJson(response)
    if payload = invalid or payload.results = invalid then return invalid
    return payload.results
end function

sub loadCatalog()
    apiKey = Trim(m.top.apiKey)
    if apiKey = "" or apiKey = "YOUR_TMDB_API_KEY"
        m.top.errorMessage = "Catalog is not configured. Add the TMDB_API_KEY repository secret and rebuild PREFLIX."
        m.top.results = []
        return
    end if

    mode = LCase(Trim(m.top.mode))
    if mode = "home"
        combined = []
        movieResults = requestCatalog("https://api.themoviedb.org/3/movie/popular", apiKey)
        tvResults = requestCatalog("https://api.themoviedb.org/3/tv/popular", apiKey)
        trendingResults = requestCatalog("https://api.themoviedb.org/3/trending/all/week", apiKey)
        if movieResults <> invalid
            for each item in movieResults
                item.home_type = "movie"
                combined.Push(item)
            end for
        end if
        if tvResults <> invalid
            for each item in tvResults
                item.home_type = "tv"
                combined.Push(item)
            end for
        end if
        if trendingResults <> invalid
            for each item in trendingResults
                if item.media_type = "movie" or item.media_type = "tv"
                    item.home_type = item.media_type
                    combined.Push(item)
                end if
            end for
        end if
        if combined.Count() = 0
            m.top.errorMessage = "TMDB could not return titles. Check the API key and Roku internet connection."
            m.top.results = []
        else
            m.top.errorMessage = ""
            m.top.results = combined
        end if
        return
    end if

    endpoint = "https://api.themoviedb.org/3/trending/all/week"
    if mode = "movies" then endpoint = "https://api.themoviedb.org/3/movie/popular"
    if mode = "shows" then endpoint = "https://api.themoviedb.org/3/tv/popular"
    if mode = "toprated" then endpoint = "https://api.themoviedb.org/3/movie/top_rated"

    results = requestCatalog(endpoint, apiKey)
    if results = invalid
        m.top.errorMessage = "Could not load TMDB. Check the API key and Roku internet connection."
        m.top.results = []
    else
        m.top.results = results
        m.top.errorMessage = ""
    end if
end sub
