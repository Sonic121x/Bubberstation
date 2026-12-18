/datum/antagonist/wire_corrupted
	name = "\improper Wire Corrupted"
	antagpanel_category = ANTAG_GROUP_WIREWEED

	show_in_antagpanel = TRUE
	antagpanel_category = "Wire Corrupted"
	show_name_in_check_antagonists = TRUE
	show_to_ghosts = TRUE
	ui_name = "AntagInfoWireCorrupted"
	suicide_cry = "为了血肉心智！！"
	var/datum/fleshmind_controller/brain_jack
	var/initial_pass_flags

/datum/antagonist/wire_corrupted/apply_innate_effects(mob/living/mob_override)
	. = ..()
	if(ishuman(owner.current)) // 自定义修改：仅为兼容人类侵蚀组件的身体应用转化
		on_gain_physical_state()

/datum/antagonist/wire_corrupted/remove_innate_effects(mob/living/mob_override = owner?.current) // 自定义修改：转移时清理原身体，直接移除身份时清理当前身体
	. = ..()
	if(ishuman(mob_override) && !isnull(initial_pass_flags)) // 自定义修改：仅清理已经转化的人类宿主
		mob_override.pass_flags = (mob_override.pass_flags & ~PASSBLOB) | (initial_pass_flags & PASSBLOB) // 自定义修改：只恢复转化影响的通行标志
		QDEL_IN(mob_override.GetComponent(/datum/component/human_corruption), 0) // 自定义修改：待反派身份移除后再清理旧身体的侵蚀能力，避免递归移除
/datum/antagonist/wire_corrupted/proc/on_gain_physical_state()
	initial_pass_flags = owner.current.pass_flags
	owner.current.pass_flags = owner.current.pass_flags | PASSBLOB
	owner.current.AddComponent(/datum/component/human_corruption, brain_jack)

/datum/antagonist/wire_corrupted/on_removal()
	. = ..()
	brain_jack = null
