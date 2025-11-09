ESX = nil
TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

RegisterServerEvent('esx_PoliceLocker:GiveItems')
AddEventHandler('esx_PoliceLocker:GiveItems', function()
	local xPlayer = ESX.GetPlayerFromId(source)

	-- Remove Any Existing Weapons
	for k,v in ipairs(xPlayer.getLoadout()) do
		local weapon = v.name
		xPlayer.removeWeapon(weapon)
	end

	-- Items
	for k,v in pairs(Config.Items) do
		xPlayer.addInventoryItem(v, 1)
	end

	-- Weapons
	for k,v in pairs(Config.Weapons) do
		xPlayer.addWeapon(v, 100)
	end

	-- Weapon Components
	for k,v in pairs(Config.WeaponComponents) do
		local weapon = v.weapon
		local component = v.component
		xPlayer.addWeaponComponent(weapon, component)
	end
end)

RegisterServerEvent('esx_PoliceLocker:DoItems')
AddEventHandler('esx_PoliceLocker:DoItems', function()
	local xPlayer = ESX.GetPlayerFromId(source)

	-- Items
	for k,v in ipairs(Config.Items) do
		if xPlayer.hasItem(v) then
			xPlayer.removeInventoryItem(v, 1)
		else
			xPlayer.addInventoryItem(v, 1)
		end
	end

	-- Weapons
	for k,v in pairs(Config.Weapons) do
		if xPlayer.hasWeapon(v) then
			xPlayer.removeWeapon(v)
		else
			xPlayer.addWeapon(v, 100)
		end
	end

	-- Weapon Components
	for k,v in pairs(Config.WeaponComponents) do
		local weapon = v.weapon
		local component = v.component
		xPlayer.addWeaponComponent(weapon, component)
	end
end)