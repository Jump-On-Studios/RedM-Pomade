jo.callback.register("jo_pomade:client:applyPomade", function(hair)
    local ped = PlayerPedId()
    if not IsPedMale(ped) then
        jo.notif.rightError(Lang.onlyForMen)
        return false
    end
    if jo.component.isCategoryEquiped(ped, "hats") then
        StartTaskItemInteraction(ped, `CONSUMABLE_HAIR_GREASE`, `APPLY_POMADE_WITH_HAT`, 1, 0, -1.0)
    else
        StartTaskItemInteraction(ped, `CONSUMABLE_HAIR_GREASE`, `APPLY_POMADE_WITH_NO_HAT`, 1, 0, -1.0)
    end
    SetTimeout(2000, function()
        jo.component.setWearableState(ped, "hair", hair, "pomade")
        jo.component.refreshPed(ped)
    end)
    return true
end)
