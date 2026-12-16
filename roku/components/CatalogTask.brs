sub init()
    m.top.functionName = "loadCatalog"
end sub

sub loadCatalog()
    apiKey = Trim(m.top.apiKey)
    if apiKey = "" or apiKey = "YOUR_TMDB_API_KEY"
        m.top.errorMessage = "Catalog is not configured. Add the TMDB_API_KEY repository secret and rebuild PREFLIX."
        m.top.results = []
        return
    end if

    mode = LCase(Trim(m.top.mode))
    endpoint = "https://api.themoviedb.org/3/trending/all/week"
    if mode = "movies" then endpoint = "https://api.themoviedb.org/3/movie/popular"
    if mode = "shows" then endpoint = "https://api.themoviedb.org/3/tv/popular"
    if mode = "toprated" then endpoint = "https://api.themoviedb.org/3/movie/top_rated"

    url = endpoint + "?api_key=" + apiKey + "&language=en-US&page=1"
    transfer = CreateObject("roUrlTransfer")
    transfer.SetUrl(url)
    transfer.SetCertificatesFile("common:/certs/ca-bundle.crt")
    transfer.InitClientCertificates()
    transfer.AddHeader("Accept", "application/json")
    response = transfer.GetToString()
    if response = invalid or response = ""
        m.top.errorMessage = "Could not reach the movie catalog. Check the Roku internet connection."
        m.top.results = []
        return
    end if

    payload = ParseJson(response)
    if payload = invalid or payload.results = invalid
        m.top.errorMessage = "The catalog provider returned an invalid response."
        m.top.results = []
        return
    end if

    m.top.results = payload.results
    m.top.errorMessage = ""
end sub
