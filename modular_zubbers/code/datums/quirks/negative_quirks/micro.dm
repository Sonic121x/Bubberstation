
/datum/quirk/micro
	name = "Small"
	desc = "不知为何，你比大多数人都矮小。你可以在自定义菜单中\
	选择具体体型。你越小，别人就越容易忽略你……\
	也越容易一脚踩到你。"
	icon = FA_ICON_MINIMIZE
	quirk_flags = QUIRK_HUMAN_ONLY|QUIRK_HIDE_FROM_SCAN|QUIRK_CHANGES_APPEARANCE
	value = -4
	hardcore_value = 0
	gain_text = span_danger("你感觉自己变小了些。")
	lose_text = span_notice("你感觉自己变大了些。")
	medical_record_text = "患者身材矮小。"
	var/static/list/size_tiers = list(
		"Small" = list(0.8, 8, 25),
		"Microsized" = list(0.7, 15, 40),
		"Microscopic" = list(0.6, 30, 50),
	)
	var/scale_applied = 0
	var/datum/component/squashable/squash_component

/datum/quirk/micro/add(client/client_source)
	var/mob/living/carbon/human/human_holder = quirk_holder
	if(!human_holder)
		return

	var/list/tier = size_tiers[client_source?.prefs?.read_preference(/datum/preference/choiced/micro_size)]
	if(!tier)
		tier = size_tiers[MICRO_DEFAULT_TIER]
	var/scale = tier[1]

	scale_applied = scale * RESIZE_DEFAULT_SIZE / human_holder.current_size
	human_holder.update_transform(scale_applied)

	// Fragility: how likely a step on us is to land, and how much it hurts.
	squash_component = human_holder.AddComponent( \
		/datum/component/squashable, \
		squash_chance = tier[3], \
		squash_damage = tier[2], \
		squash_flags = SQUASHED_ALWAYS_IF_DEAD|SQUASHED_DONT_SQUASH_IN_CONTENTS|SQUASHED_SHOULD_BE_DOWN, \
	)

/datum/quirk/micro/remove()
	var/mob/living/carbon/human/human_holder = quirk_holder
	if(!human_holder)
		return
	if(scale_applied)
		human_holder.update_transform(1.0 / scale_applied)
		scale_applied = 0
	QDEL_NULL(squash_component)

/datum/quirk_constant_data/micro
	associated_typepath = /datum/quirk/micro
	customization_options = list(/datum/preference/choiced/micro_size)

/datum/preference/choiced/micro_size
	category = PREFERENCE_CATEGORY_MANUALLY_RENDERED
	savefile_key = "micro_size"
	savefile_identifier = PREFERENCE_CHARACTER

/datum/preference/choiced/micro_size/init_possible_values()
	. = list()
	for(var/tier_name in /datum/quirk/micro::size_tiers)
		. += tier_name

/datum/preference/choiced/micro_size/create_default_value()
	return MICRO_DEFAULT_TIER

/datum/preference/choiced/micro_size/compile_constant_data()
	var/list/data = ..()
	var/list/titles = list()
	for(var/tier_name in /datum/quirk/micro::size_tiers)
		var/list/tier = /datum/quirk/micro::size_tiers[tier_name]
		titles[tier_name] = "[chinese_zubbers_quirk_display(tier_name)]（缩小[100 - round(tier[1] * 100)]%）"
	data[CHOICED_PREFERENCE_DISPLAY_NAMES] = titles
	return data

/datum/preference/choiced/micro_size/is_accessible(datum/preferences/preferences)
	. = ..()
	if(!.)
		return FALSE
	return MICRO_DEFAULT_TIER in preferences.all_quirks

/datum/preference/choiced/micro_size/apply_to_human(mob/living/carbon/human/target, value)
	return
