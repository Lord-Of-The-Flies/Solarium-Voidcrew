GLOBAL_LIST_INIT(skill_types, subtypesof(/datum/skill))

/datum/skill
	var/name = "Skilling"
	var/title = "Skiller"
	var/desc = "the art of doing things"
	///Dictionary of modifier type - list of modifiers (indexed by level). 15 entries in each list for all 15 skill levels.
	var/modifiers = list(SKILL_SPEED_MODIFIER = list(1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1)) //Dictionary of modifier type - list of modifiers (indexed by level). 15 entries in each list for all 15 skill levels.
	///List Path pointing to the skill item reward that will appear when a user finishes leveling up a skill
	var/skill_item_path
	///List associating different messages that appear on level up with different levels
	var/list/levelUpMessages = list()
	///List associating different messages that appear on level up with different levels
	var/list/levelDownMessages = list()

/datum/skill/proc/get_skill_modifier(modifier, level)
	return modifiers[modifier][level] //Levels range from 1 (None) to 7 (Legendary)
/**
 * new: sets up some lists.
 *
 *Can't happen in the datum's definition because these lists are not constant expressions
 */
/datum/skill/New()
	. = ..()
	levelUpMessages = list(span_nicegreen("Что вообще такое [name]? Сообщите админу, если увидите это сообщение."),
	span_nicegreen("Я начинаю понимать, что такое [name]!"),
	span_nicegreen("Я немного улучшил навык «[name]»!"),
	span_nicegreen("Я заметно улучшил навык «[name]»!"),
	span_nicegreen("Я чувствую, что стал довольно опытным в «[name]»!"),
	span_nicegreen("После долгой практики я начал понимать тонкости и удивительную глубину «[name]». Теперь я считаю себя мастером-[title]."),
	span_nicegreen("Я достиг уровня грандмастера в «[name]». Мои навыки вызывают уважение."),
	span_nicegreen("Я стал ветераном «[name]». Опыт превращается в чутьё."),
	span_nicegreen("Я достиг уровня чемпиона в «[name]». Мало кто может сравниться со мной."),
	span_nicegreen("Я стал героем «[name]». Моё мастерство вдохновляет окружающих."),
	span_nicegreen("Мои навыки «[name]» достигли мифического уровня. Легенды не врут."),
	span_nicegreen("Я постиг эпические глубины «[name]». Обыденное для меня — чудо для других."),
	span_nicegreen("Я достиг уровня парагона в «[name]». Совершенство становится привычкой."),
	span_nicegreen("Я превзошёл человеческие пределы в «[name]». Трансцендентность близка."),
	span_nicegreen("Невероятными усилиями я достиг вершины в «[name]». Наконец-то я могу считать себя легендарным [title]!") )
	levelDownMessages = list(span_nicegreen("Я каким-то образом полностью утратил понимание «[name]». Сообщите админу, если увидите это."),
	span_nicegreen("Я начинаю забывать, что такое «[name]». Нужно больше практики..."),
	span_nicegreen("Я немного ухудшил навык «[name]». Нужно продолжать практиковаться..."),
	span_nicegreen("Я немного ухудшил навык «[name]»..."),
	span_nicegreen("Я теряю опыт в «[name]»..."),
	span_nicegreen("Я чувствую, что теряю мастерство в «[name]»."),
	span_nicegreen("Я чувствую, что мои навыки «[name]» уровня грандмастера ухудшились."),
	span_nicegreen("Я теряю ветеранскую форму в «[name]»."),
	span_nicegreen("Я больше не чувствую себя чемпионом в «[name]»."),
	span_nicegreen("Героический блеск «[name]» тускнеет."),
	span_nicegreen("Мифическая глубина «[name]» ускользает от меня."),
	span_nicegreen("Эпическое мастерство «[name]» становится воспоминанием."),
	span_nicegreen("Уровень парагона в «[name]» больше не поддерживается."),
	span_nicegreen("Я больше не трансцендентен в «[name]»."),
	span_nicegreen("Я чувствую, что мои легендарные навыки «[name]» ухудшились. Потребуется интенсивная тренировка, чтобы восстановить их.") )

/**
 * level_gained: Gives skill levelup messages to the user
 *
 * Only fires if the xp gain isn't silent, so only really useful for messages.
 * Arguments:
 * * mind - The mind that you'll want to send messages
 * * new_level - The newly gained level. Can check the actual level to give different messages at different levels, see defines in skills.dm
 * * old_level - Similar to the above, but the level you had before levelling up.
 * * silent - Silences the announcement if TRUE
 */
/datum/skill/proc/level_gained(datum/mind/mind, new_level, old_level, silent)
	if(silent)
		return
	to_chat(mind.current, levelUpMessages[new_level]) //new_level will be a value from 1 to 15, so we get appropriate message from the 15-element levelUpMessages list
/**
 * level_lost: See level_gained, same idea but fires on skill level-down
 */
/datum/skill/proc/level_lost(datum/mind/mind, new_level, old_level, silent)
	if(silent)
		return
	to_chat(mind.current, levelDownMessages[old_level]) //old_level will be a value from 1 to 15, so we get appropriate message from the 15-element levelDownMessages list

/**
 * try_skill_reward: Checks to see if a user is eligable for a tangible reward for reaching a certain skill level
 *
 * Currently gives the user a special cloak when they reach a legendary level at any given skill
 * Arguments:
 * * mind - The mind that you'll want to send messages and rewards to
 * * new_level - The current level of the user. Used to check if it meets the requirements for a reward
 */
/datum/skill/proc/try_skill_reward(datum/mind/mind, new_level)
	if (new_level != SKILL_LEVEL_LEGENDARY)
		return
	if (!ispath(skill_item_path))
		to_chat(mind.current, span_nicegreen("Мой легендарный навык «[name]» впечатляет, но, похоже, у Профессиональной ассоциации «[title]» нет статусных символов, чтобы отметить мои способности. Надо сообщить об этом Центкому — может, они что-то сделают."))
		return
	if (LAZYFIND(mind.skills_rewarded, src.type))
		to_chat(mind.current, span_nicegreen("Похоже, Профессиональная ассоциация «[title]» больше не пришлёт мне статусный символ."))
		return
	podspawn(list(
		"target" = get_turf(mind.current),
		"style" = /datum/pod_style/advanced,
		"spawn" = skill_item_path,
		"delays" = list(POD_TRANSIT = 150, POD_FALLING = 4, POD_OPENING = 30, POD_LEAVING = 30)
	))
	to_chat(mind.current, span_nicegreen("Мой легендарный навык привлёк внимание Профессиональной ассоциации «[title]». Похоже, они отправляют мне статусный символ в честь моих способностей."))
	LAZYADD(mind.skills_rewarded, src.type)
