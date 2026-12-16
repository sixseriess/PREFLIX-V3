sub init()
    m.top.functionName = "loadCatalog"
end sub

' Runs on the SceneGraph Task thread, not the UI/render thread.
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

' Build the complete poster tree in the Task thread. Returning one ContentNode
' keeps per-poster node creation and field writes off the render thread.
function buildCatalogContent(items as Object) as Object
    content = CreateObject("roSGNode", "ContentNode")
    count = 0

    if items <> invalid
        for each item in items
            if item.poster_path <> invalid and item.poster_path <> ""
                displayTitle = ""
                if item.title <> invalid then displayTitle = item.title
                if item.name <> invalid then displayTitle = item.name
                if displayTitle <> ""
                    poster = content.CreateChild("ContentNode")
                    poster.title = displayTitle
                    poster.shortDescriptionLine1 = displayTitle
                    poster.hdPosterUrl = "https://image.tmdb.org/t/p/w342" + item.poster_path
                    if item.overview <> invalid then poster.description = item.overview

                    releaseDate = ""
                    if item.release_date <> invalid then releaseDate = item.release_date
                    if item.first_air_date <> invalid then releaseDate = item.first_air_date
                    if Len(releaseDate) >= 4 then poster.shortDescriptionLine2 = Left(releaseDate, 4)

                    count = count + 1
                end if
            end if
        end for
    end if

    return { content: content, count: count }
end function

function loadCatalog() as Void
    ' Snapshot both inputs once rather than repeatedly rendezvousing with the
    ' render-owned Task node while the network request is being prepared.
    inputs = m.top.getFields()
    apiKey = Trim(inputs.apiKey)
    mode = LCase(Trim(inputs.mode))

    if apiKey = "" or apiKey = "YOUR_TMDB_API_KEY"
        m.top.errorMessage = "TMDB key is missing from this package. Check the TMDB_API_KEY Actions secret."
        return
    end if

    endpoint = "https://api.themoviedb.org/3/trending/all/week"
    if mode = "movies" then endpoint = "https://api.themoviedb.org/3/movie/popular"
    if mode = "shows" then endpoint = "https://api.themoviedb.org/3/tv/popular"
    if mode = "toprated" then endpoint = "https://api.themoviedb.org/3/movie/top_rated"

    result = requestCatalog(endpoint, apiKey)
    if result.results = invalid
        m.top.errorMessage = result.error
        return
    end if

    built = buildCatalogContent(result.results)
    m.top.resultCount = built.count
    m.top.errorMessage = ""
    m.top.catalogContent = built.content
end function
