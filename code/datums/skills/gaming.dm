/datum/skill/gaming
	name = "Игры"
	title = "Игрок"
	desc = "Мой навык как геймера. Помогает легко побеждать боссов, доминировать в Orion Trail и заставляет хотеть геймерского топлива."
	modifiers = list(SKILL_PROBS_MODIFIER = list(0, 5, 10, 15, 15, 20, 25, 30, 35, 40, 45, 50, 55, 60, 65),
				SKILL_RANDS_MODIFIER = list(0, 1, 2, 3, 4, 5, 7, 8, 9, 10, 12, 14, 16, 18, 20))
	skill_item_path = /obj/item/clothing/neck/cloak/skill_reward/gaming

/datum/skill/gaming/New()
	. = ..()
	levelUpMessages[1] = span_nicegreen("Я начинаю осваивать управление в этих играх...")
	levelUpMessages[4] = span_nicegreen("Я начинаю понимать мету этих аркадных игр. Если бы я оптимизировал стратегию и отточил технику...")
	levelUpMessages[6] = span_nicegreen("Невероятными усилиями я достиг вершины в «[name]». Интересно, как стать ещё сильнее... Может, геймерское топливо действительно поможет?")
