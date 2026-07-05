Storage = {}

local RESOURCE = GetCurrentResourceName()

local function ReadFile(file)
    local content = LoadResourceFile(RESOURCE, "data/" .. file)

    if not content or content == "" then
        return {}
    end

    local ok, decoded = pcall(json.decode, content)

    if not ok then
        return {}
    end

    return decoded
end

local function WriteFile(file, data)
    SaveResourceFile(
        RESOURCE,
        "data/" .. file,
        json.encode(data, { indent = true }),
        -1
    )
end

Storage.Load = ReadFile
Storage.Save = WriteFile