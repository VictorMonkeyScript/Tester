-- Rubis Script Loader

local HttpService = game:GetService("HttpService")

local URL = "https://api.rubis.app/v2/scrap/x6RBU7F5WJ2N3XrS/raw"

local function LoadScript()
    local success, response = pcall(function()
        return game:HttpGet(URL, true)
    end)

    if success and response then
        local func = loadstring(response)

        if func then
            return func()
        else
            warn("Failed to compile script.")
        end
    else
        warn("Failed to fetch script from Rubis.")
    end
end

LoadScript()
