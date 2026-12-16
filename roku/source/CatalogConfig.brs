' Add your TMDB v3 API key here to enable the live movie and TV catalog.
' Get a key from https://www.themoviedb.org/settings/api
' Keep this key private if you distribute the channel publicly.
' Packaging injects the TMDB_API_KEY repository secret when available.
function getCatalogApiKey() as String
    return "YOUR_TMDB_API_KEY"
end function
