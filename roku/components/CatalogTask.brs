sub init()
    m.top.functionName = "loadCatalog"
end sub

' Runs only on the SceneGraph Task thread.
function requestCatalog(endpoint as String, apiKey as String) as Object
    url = endpoint + "?api_key=" + apiKey + "&language=en-US&page=1"

    transfer = CreateObject("roUrlTransfer")
    port = CreateObject("roMessagePort")
    transfer.SetUrl(url)
    transfer.SetCertificatesFile("common:/certs/ca-bundle.crt")
    transfer.InitClientCertificates()
    transfer.SetMessagePort(port)
    transfer.SetConnectionTimeout(10000)
    transfer.SetMinimumTransferRate(1, 10)
    transfer.RetainBodyOnError(true)
    transfer.AddHeader("Accept", "application/json")

    if not transfer.AsyncGetToString()
        return { items: invalid, error: "Roku could not start the TMDB request. Check the device internet connection." }
    end if

    ' Wait is measured in milliseconds. Cancel the transfer if TMDB does not
    ' finish so a slow or stalled connection cannot leave the Task running.
    event = wait(20000, port)
    if event = invalid
        transfer.AsyncCancel()
        return { items: invalid, error: "TMDB timed out after 20 seconds. Check Roku internet/DNS, then try again." }
    end if

    response = event.GetString()
    responseCode = transfer.GetResponseCode()

    if response = invalid or response = ""
        if responseCode > 0
            return { items: invalid, error: "TMDB returned HTTP " + StrI(responseCode) + "." }
        end if
        failure = transfer.GetFailureReason()
        message = "Could not reach TMDB. Check the Roku internet connection, DNS, and date/time."
        if failure <> invalid and failure <> "" then message = message + " " + failure
        return { items: invalid, error: message }
    end if

    ' ParseJson is restricted to Task-thread use in SceneGraph applications.
    payload = ParseJson(response)
    if responseCode < 200 or responseCode >= 300
        message = "TMDB returned HTTP " + StrI(responseCode) + "."
        if payload <> invalid and payload.status_message <> invalid
            message = message + " " + payload.status_message
        end if
        if responseCode = 401
            message = message + " Verify the TMDB v3 API Key in the TMDB_API_KEY Actions secret."
        end if
        return { items: invalid, error: message }
    end if

    if payload = invalid
        return { items: invalid, error: "TMDB responded, but its JSON could not be parsed." }
    end if
    if payload.results = invalid
        message = "TMDB response did not contain a results list."
        if payload.status_message <> invalid then message = message + " " + payload.status_message
        return { items: invalid, error: message }
    end if

    return { items: payload.results, error: "" }
end function

' Build the entire ContentNode tree while it is owned by this Task thread.
' The completed tree is handed to the render thread in one field assignment.
function buildCatalogContent(items as Object) as Object
    content = CreateObject("roSGNode", "ContentNode")

    if items = invalid then return content

    for each item in items
        if item.poster_path <> invalid and item.poster_path <> ""
            displayTitle = ""
            if item.title <> invalid then displayTitle = item.title
            if item.name <> invalid then displayTitle = item.name

            if displayTitle <> ""
                poster = content.CreateChild("ContentNode")
                posterFields = {
                    title: displayTitle
                    shortDescriptionLine1: displayTitle
                    hdPosterUrl: "https://image.tmdb.org/t/p/w342" + item.poster_path
                }

                if item.overview <> invalid then posterFields.description = item.overview

                releaseDate = ""
                if item.release_date <> invalid then releaseDate = item.release_date
                if item.first_air_date <> invalid then releaseDate = item.first_air_date
                if Len(releaseDate) >= 4
                    posterFields.shortDescriptionLine2 = Left(releaseDate, 4)
                end if

                poster.SetFields(posterFields)
            end if
        end if
    end for

    return content
end function

sub loadCatalog()
    ' Snapshot the minimum input fields before doing network work.
    inputs = m.top.GetFields()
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
    if result.items = invalid
        m.top.errorMessage = result.error
        return
    end if

    content = buildCatalogContent(result.items)
    m.top.errorMessage = ""
    m.top.catalogContent = content
end sub
