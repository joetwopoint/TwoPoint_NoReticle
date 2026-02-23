Config = {}

-- If true, script allows all weapons in the GROUP_SNIPER weapon group
Config.AllowSniperGroup = true

-- Extra whitelist (useful for custom weapons or if a weapon doesn't report group properly)
-- Add/remove weapon names as needed
Config.SniperWhitelist = {
    [`WEAPON_SNIPERRIFLE`] = true,
    [`WEAPON_HEAVYSNIPER`] = true,
    [`WEAPON_HEAVYSNIPER_MK2`] = true,
    [`WEAPON_MARKSMANRIFLE`] = true,
    [`WEAPON_MARKSMANRIFLE_MK2`] = true,
    [`WEAPON_PRECISIONRIFLE`] = true, -- newer GTA weapon
}

-- Hide reticle only when armed (recommended true)
Config.OnlyWhenArmed = true
