JSON = {}

local RESOURCE = GetCurrentResourceName()

function JSON.Load(file)
    local content = LoadResourceFile(RESOURCE, ("data/%s.json"):format(file))

    if not content or content == "" then
        return {}
    end

    local ok, data = pcall(json.decode, content)

    if not ok then
        print(("[Zaak Appearance] Failed to decode %s.json"):format(file))
        return {}
    end

    return data
end

function JSON.Save(file, data)
    SaveResourceFile(
        RESOURCE,
        ("data/%s.json"):format(file),
        json.encode(data, { indent = true }),
        -1
    )
end

function JSON.NextID(data)
    local max = 0

    for _, v in ipairs(data) do
        if v.id and v.id > max then
            max = v.id
        end
    end

    return max + 1
end