/datum/skill/cleaning
	name = "Уборка"
	title = "Уборщик"
	desc = "Меня определяет не то, что под маской, а то, что я вытираю."
	modifiers = list(SKILL_SPEED_MODIFIER = list(1, 0.9, 0.8, 0.7, 0.6, 0.5, 0.36, 0.32, 0.29, 0.26, 0.24, 0.22, 0.2, 0.18, 0.16)) //speed also touches probability in using up a soap's charge
	skill_item_path = /obj/item/clothing/neck/cloak/skill_reward/cleaning
