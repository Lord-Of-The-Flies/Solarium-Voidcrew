#ifdef ASTRAMILITARUM
/// The new lobby uses the same hull restrictions and house styles as our purchase wizard.
/proc/lobby_ship_affiliations()
	ensure_ship_factions_initialized()
	var/list/result = list()
	for(var/faction_id in GLOB.ship_factions)
		var/datum/ship_faction/faction = GLOB.ship_factions[faction_id]
		var/list/subfactions = list()
		for(var/subfaction_id in GLOB.ship_subfactions)
			var/datum/ship_subfaction/subfaction = GLOB.ship_subfactions[subfaction_id]
			if(subfaction.faction_id != faction.id)
				continue
			var/list/hulls = list()
			for(var/datum/map_template/shuttle/voidcrew/hull as anything in get_purchasable_ship_templates_for_faction(faction.id))
				var/datum/ship_theme/theme = subfaction.get_theme_for_hull(hull)
				hulls["[hull.type]"] = theme?.id
			subfactions += list(list("id" = subfaction.id, "name" = subfaction.name, "desc" = subfaction.desc, "prefix" = subfaction.get_registry_prefix(), "hulls" = hulls))
		result += list(list("id" = faction.id, "name" = faction.name, "subfactions" = subfactions))
	return result

/// Pure validation shared by the launch path and integration tests. Never trust the UI filter.
/proc/lobby_ship_subfaction(subfaction_id, datum/map_template/shuttle/voidcrew/hull, datum/ship_theme/theme)
	ensure_ship_factions_initialized()
	if(!istext(subfaction_id) || !hull)
		return null
	var/datum/ship_subfaction/subfaction = GLOB.ship_subfactions[subfaction_id]
	if(!subfaction || !hull.is_available_to_faction(subfaction.faction_id))
		return null
	if(subfaction.get_theme_for_hull(hull) != theme)
		return null
	return subfaction
#endif
