jo.framework:registerUseItem(Config.items.pomade, true, function(source)
	local skin = jo.framework:getUserSkin(source)
	TriggerEvent("print", skin.hair)
	if not skin.hair then
		jo.notif.rightError(source, Lang.noHair)
		return
	end
	if not skin.hair.hash then
		jo.notif.rightError(source, Lang.noCompatibleHair)
		return
	end
	jo.callback.triggerClient("jo_pomade:client:applyPomade", source, function(isApplied)
		if isApplied then
			jo.framework:removeItem(source, Config.items.pomade, 1)
		end
	end, skin.hair)
end)
