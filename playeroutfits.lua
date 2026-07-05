Database.PlayerOutfits = {}

local FILE = "playeroutfits.json"

local function Load()
    return Storage.Load(FILE)
end

local function Save(data)
    Storage.Save(FILE, data)
end

function Database.PlayerOutfits.GetAllByCitizenID(citizenid)
    local outfits = Load()
    local result = {}

    for _, outfit in ipairs(outfits) do
        if outfit.citizenid == citizenid then
            result[#result + 1] = outfit
        end
    end

    return result
end

function Database.PlayerOutfits.GetByID(id)
    local outfits = Load()

    for _, outfit in ipairs(outfits) do
        if outfit.id == id then
            return outfit
        end
    end

    return nil
end

function Database.PlayerOutfits.GetByOutfit(name, citizenid)
    local outfits = Load()

    for _, outfit in ipairs(outfits) do
        if outfit.outfitname == name and outfit.citizenid == citizenid then
            return outfit
        end
    end

    return nil
end

function Database.PlayerOutfits.Add(citizenid, outfitname, model, components, props)
    local outfits = Load()

    local id = #outfits + 1

    outfits[#outfits + 1] = {
        id = id,
        citizenid = citizenid,
        outfitname = outfitname,
        model = model,
        components = components,
        props = props
    }

    Save(outfits)

    return id
end

function Database.PlayerOutfits.Update(id, model, components, props)
    local outfits = Load()

    for i, outfit in ipairs(outfits) do
        if outfit.id == id then
            outfit.model = model
            outfit.components = components
            outfit.props = props

            Save(outfits)

            return true
        end
    end

    return false
end

function Database.PlayerOutfits.DeleteByID(id)
    local outfits = Load()

    for i, outfit in ipairs(outfits) do
        if outfit.id == id then
            table.remove(outfits, i)

            Save(outfits)

            return
        end
    end
end