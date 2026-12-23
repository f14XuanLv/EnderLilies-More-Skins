local UEHelpers = require("UEHelpers")

local ASSET_PATH = "/Game/Mods/EnderLilies_More_Skins_Mod/ExtendSkinAssets.ExtendSkinAssets"
local BASE_LEVELS = {1, 2, 5, 7, 9, 11}
local LAST_STORY_LEVEL = 10
local APPEARANCE_RELICS = {
    FName("i_passive_override_skin_level"),     -- Lost Heirloom
    FName("i_passive_override_skin_level_max"), -- Blighted Phantom
}

local function valid(obj)
    return obj and obj:IsValid()
end

local function loadAsset(path)
    local obj = StaticFindObject(path)
    if not valid(obj) then
        LoadAsset(path)
        obj = StaticFindObject(path)
    end
    if valid(obj) then return obj end
end

local function objectName(obj)
    return valid(obj) and obj:GetFName():ToString() or nil
end

-- Cache names only. The game owns the atlas, skeleton, notifies and light for each row.
local skins
local function buildSkinTable()
    local byId, order = {}, {}
    local function add(id, level)
        byId[id] = {id = id, level = level, variants = {0}}
        order[#order + 1] = id
    end
    for i, level in ipairs(BASE_LEVELS) do
        add(string.format("p%04d", i), level)
    end

    local data = loadAsset(ASSET_PATH)
    local textures = data and data.ExtendSkinTextures
    if textures then
        for i = 1, textures:GetArrayNum() do
            local name = objectName(textures[i]) or ""
            local id, variant = name:match("^(p%d%d%d%d)_(%d+)_Lily$")
            id = id or name:match("^(p%d%d%d%d)_Lily$")
            if id then
                if not byId[id] then add(id) end
                if variant then table.insert(byId[id].variants, tonumber(variant)) end
            end
        end
    end

    -- CreateMoreLilySkins.py appends advanced rows after row 11 in sorted ID order.
    table.sort(order)
    local result = {}
    for index, id in ipairs(order) do
        local skin = byId[id]
        skin.level = skin.level or (BASE_LEVELS[#BASE_LEVELS] + index - #BASE_LEVELS)
        table.sort(skin.variants)
        result[index] = skin
    end
    if textures then skins = result end
    return result
end

local function textureName(skin, variant)
    if variant == 0 then return skin.id .. "_Lily" end
    return skin.id .. "_" .. variant .. "_Lily"
end

local function nextVariant(skin, atlas)
    local current = objectName(atlas.atlasPages[1])
    for i, variant in ipairs(skin.variants) do
        if current == textureName(skin, variant) then
            return skin.variants[i % #skin.variants + 1]
        end
    end
    return 0 -- Restore the base texture when leaving ghost mode.
end

local function loadTexture(id, name)
    local path = string.format("/Game/_Zenith/Characters/%s_Lily/Textures/%s.%s", id, name, name)
    local texture = loadAsset(path)
    if not texture then error("Missing skin texture " .. path) end
    return texture
end

-- Atlas assets are shared. A later relic equip must not pick up an old ghost or variant.
local function restoreBaseTexture(atlas)
    local id = objectName(atlas):match("^(p%d%d%d%d)_Lily%-atlas$")
    if id and objectName(atlas.atlasPages[1]) ~= id .. "_Lily" then
        atlas.atlasPages[1] = loadTexture(id, id .. "_Lily")
    end
end

local function removeAppearanceRelics(equip)
    for _, id in ipairs(APPEARANCE_RELICS) do
        if equip:IsPassiveEquipped(id) and not equip:UnequipPassive(id) then
            error("Could not unequip " .. id:ToString())
        end
    end
end

-- RefreshPawnSpineData recreates track 0 at time zero. Keep only scalar values
-- across the refresh, since the old Spine track entry is no longer usable.
local function playback(anim)
    local track = anim:GetCurrent(0)
    if not valid(track) then return end
    local name = track:GetAnimationName():ToString()
    if name == "" then return end
    return {
        name = name, time = track:GetTrackTime(), last = track:GetAnimationLast(),
        duration = track:GetAnimationDuration(), loop = track:GetLoop(),
    }
end

local function resumePlayback(anim, previous)
    if not previous then return end
    local track = anim:GetCurrent(0)
    if valid(track) and track:GetTrackTime() == 0
        and track:GetAnimationName():ToString() == previous.name
        and track:GetLoop() == previous.loop
        and math.abs(track:GetAnimationDuration() - previous.duration) < 0.001 then
        track:SetTrackTime(previous.time)
        track:SetAnimationLast(previous.last)
    end
end

local function switchLevel(pc, level)
    local params = pc.ParameterPlayerComponent
    if level <= LAST_STORY_LEVEL and params:GetSkinLevel(true) ~= level then
        -- For story levels this already triggers RefreshPawnSpineData synchronously.
        params:SetSkinLevel(level)
    else
        -- SetSkinLevel caps at 10. The relic override caps at 11 and resets on respawn.
        -- Keep the selected row as before, then let the controller refresh it once.
        if level > LAST_STORY_LEVEL then params.SkinLevel = level end
        pc:RefreshPawnSpineData()
    end
end

local function SwitchSkin(index)
    local pc = UEHelpers.GetPlayerController()
    if not valid(pc) or not valid(pc.PawnCharacter) then return end
    local lily = pc.PawnCharacter
    local anim = lily.SpineSkeletonAnimationEx
    local equip = pc.PassiveEquipComponent
    if not valid(anim) or not valid(anim.Atlas) or not valid(equip)
        or not valid(pc.ParameterPlayerComponent) then return end

    if index == 0 then
        local previous = playback(anim)
        removeAppearanceRelics(equip)
        resumePlayback(anim, previous)
        anim.Atlas.atlasPages[1] = nil
        return
    end

    local skin = (skins or buildSkinTable())[index]
    if not skin then return end
    local tableLib = StaticFindObject("/Script/Engine.Default__DataTableFunctionLibrary")
    if not valid(tableLib) or not valid(lily.SpineDataDatatable)
        or not tableLib:DoesDataTableRowExist(lily.SpineDataDatatable, FName(tostring(skin.level))) then
        error("Missing Spine data row " .. skin.level .. " for " .. skin.id)
    end

    -- Unequipping can synchronously replace Lily's atlas. Decide which variant the
    -- player requested from the visible texture, then re-read the atlas afterwards.
    local target = skin.id .. "_Lily-atlas"
    local variant = objectName(anim.Atlas) == target and nextVariant(skin, anim.Atlas) or 0
    local name = textureName(skin, variant)
    local texture = loadTexture(skin.id, name)

    local previous = playback(anim)
    removeAppearanceRelics(equip)
    if objectName(anim.Atlas) ~= target then
        restoreBaseTexture(anim.Atlas)
        switchLevel(pc, skin.level)
        if objectName(anim.Atlas) ~= target then
            error("Could not apply " .. skin.id .. " from row " .. skin.level)
        end
    end
    resumePlayback(anim, previous)
    if objectName(anim.Atlas.atlasPages[1]) ~= name then
        anim.Atlas.atlasPages[1] = texture
    end
end

local function bind(key, index)
    RegisterKeyBind(key, {ModifierKey.ALT}, function()
        ExecuteInGameThread(function()
            local ok, err = pcall(SwitchSkin, index)
            if not ok then print("[SwitchSkinMod] " .. tostring(err) .. "\n") end
        end)
    end)
end

local keys = {
    Key.ONE, Key.TWO, Key.THREE, Key.FOUR, Key.FIVE, Key.SIX, Key.SEVEN, Key.EIGHT, Key.NINE,
    Key.A, Key.B, Key.C, Key.D, Key.E, Key.F, Key.G, Key.H, Key.I, Key.J, Key.K, Key.L, Key.M,
    Key.N, Key.O, Key.P, Key.Q, Key.R, Key.S, Key.T, Key.U, Key.V, Key.W, Key.X, Key.Y, Key.Z,
}
for i, key in ipairs(keys) do bind(key, i) end
bind(Key.ZERO, 0)
print("[SwitchSkinMod] Loaded\n")
