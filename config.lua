Config = {}

-- Enable blip for police locker
Config.EnableBlip = true
Config.BlipSprite = 58

-- Locker Location
Config.Location = vector3(479.222, -996.7648, 30.67834)

-- Locker Locations (If you want more than one locker location)
Config.MultipleLocations = false
Config.Locations = {
    vector3(479.222, -996.7648, 30.67834)
}

-- Locker items (not weapons)
Config.Items = {
    'radio'
}

-- Locker weapons
Config.Weapons = {
    'weapon_flashlight',
    'weapon_combatpistol',
    'weapon_stungun',
    'weapon_combatshotgun',
    'weapon_carbinerifle'
}

-- Weapon Components
Config.WeaponComponents = {
    {
        -- Combat Pistol Flashlight
        weapon = 'weapon_combatpistol',
        component = 'flashlight'
    },
    {
        -- Combat Shotgun Flashlight
        weapon = 'weapon_combatshotgun',
        component = 'flashlight'
    },
    {
        -- Carbine Rifle Flashlight
        weapon = 'weapon_carbinerifle',
        component = 'flashlight'
    },
    {
        -- Carbine Rifle Scope
        weapon = 'weapon_carbinerifle',
        component = 'scope'
    },
    {
        -- Carbine Rifle Grip
        weapon = 'weapon_carbinerifle',
        component = 'grip'
    }
}