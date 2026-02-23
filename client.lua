--[[
    TwoPoint Development
    No Reticle (Except Snipers)
    v1.0.0
]]

local SNIPER_GROUP = GetHashKey("GROUP_SNIPER")

local function IsWeaponAllowedReticle(weaponHash)
    if not weaponHash or weaponHash == 0 then
        return false
    end

    -- Explicit whitelist first (best for custom weapons / edge cases)
    if Config.SniperWhitelist[weaponHash] then
        return true
    end

    -- Built-in weapon group check
    if Config.AllowSniperGroup then
        local weaponGroup = GetWeapontypeGroup(weaponHash)
        if weaponGroup == SNIPER_GROUP then
            return true
        end
    end

    return false
end

CreateThread(function()
    while true do
        local sleep = 250
        local ped = PlayerPedId()

        if DoesEntityExist(ped) and not IsEntityDead(ped) then
            local weaponHash = GetSelectedPedWeapon(ped)

            local shouldCheck = true
            if Config.OnlyWhenArmed then
                -- 4 = any weapon type (melee/firearm/explosive/etc)
                shouldCheck = IsPedArmed(ped, 4)
            end

            if shouldCheck then
                -- If the current weapon is NOT an allowed sniper, hide reticle every frame
                if not IsWeaponAllowedReticle(weaponHash) then
                    sleep = 0
                    HideHudComponentThisFrame(14) -- 14 = Reticle
                end
            end
        end

        Wait(sleep)
    end
end)
