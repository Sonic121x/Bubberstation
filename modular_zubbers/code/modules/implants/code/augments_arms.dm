//IMPLANTS
/obj/item/organ/cyberimp/arm/toolkit/rope
	name = "攀爬钩植入体"
	desc = "一个植入体内的抓钩。"
	items_to_create = list(/obj/item/climbing_hook/implanted)

/obj/item/flashlight/seclite/implant
	name = "植入式安保手电筒"
	desc = "一枚取自安保手电筒的坚固灯头，安装在你掌根处。屈起手臂并按下灯头即可开关。"
	icon = 'modular_zubbers/icons/obj/equipment/seclite_implant.dmi'
	icon_state = "mini-light"
	inhand_icon_state = "mini-light"
	lefthand_file = 'modular_zubbers/icons/mob/inhands/seclite_implant_lefthand.dmi'
	righthand_file = 'modular_zubbers/icons/mob/inhands/seclite_implant_righthand.dmi'
	force = 0

/obj/item/organ/cyberimp/arm/toolkit/seclite
	name = "安保手电筒植入体"
	desc = "一款植入掌心内的安保手电筒型号。"
	items_to_create = list(/obj/item/flashlight/seclite/implant)

/obj/item/organ/cyberimp/arm/toolkit/penfour
	name = "四色笔植入体"
	desc = "一种内含四色笔的义体指尖替代物。"
	items_to_create = list(/obj/item/pen/fourcolor)

/obj/item/organ/cyberimp/arm/toolkit/tape_recorder
	name = "通用录音机植入体"
	desc = "植入前臂内的磁带录音机。连按手腕上的按钮三次即可快速开始或停止录音。更多控制装置位于磁带仓面板的内侧。"
	items_to_create = list(/obj/item/taperecorder)

/obj/item/organ/cyberimp/arm/toolkit/foamforce_implant
	name = "咚克软弹出式发射器植入体"
	desc = "一款来自咚克软的植入式泡沫飞镖发射器。请勿瞄准面部。请勿使用改装飞镖。"
	items_to_create = list(/obj/item/gun/ballistic/toy/foamforce_implant)

//LEFT ARM IMPLANTS
/obj/item/organ/cyberimp/arm/toolkit/power_cord/left_arm
	zone = BODY_ZONE_L_ARM
	slot = ORGAN_SLOT_LEFT_ARM_AUG

/obj/item/organ/cyberimp/arm/toolkit/rope/left_arm
	zone = BODY_ZONE_L_ARM
	slot = ORGAN_SLOT_LEFT_ARM_AUG

/obj/item/organ/cyberimp/arm/toolkit/lighter/left_arm
	zone = BODY_ZONE_L_ARM
	slot = ORGAN_SLOT_LEFT_ARM_AUG

/obj/item/organ/cyberimp/arm/toolkit/seclite/left_arm
	zone = BODY_ZONE_L_ARM
	slot = ORGAN_SLOT_LEFT_ARM_AUG

/obj/item/organ/cyberimp/arm/toolkit/pillow/left_arm
	zone = BODY_ZONE_L_ARM
	slot = ORGAN_SLOT_LEFT_ARM_AUG

/obj/item/organ/cyberimp/arm/toolkit/penfour/left_arm
	zone = BODY_ZONE_L_ARM
	slot = ORGAN_SLOT_LEFT_ARM_AUG

/obj/item/organ/cyberimp/arm/toolkit/tape_recorder/left_arm
	zone = BODY_ZONE_L_ARM
	slot = ORGAN_SLOT_LEFT_ARM_AUG

/obj/item/organ/cyberimp/arm/toolkit/foamforce_implant/left_arm
	zone = BODY_ZONE_L_ARM
	slot = ORGAN_SLOT_LEFT_ARM_AUG

//RIGHT ARM IMPLANTS
/obj/item/organ/cyberimp/arm/toolkit/power_cord/right_arm
	zone = BODY_ZONE_R_ARM
	slot = ORGAN_SLOT_RIGHT_ARM_AUG

/obj/item/organ/cyberimp/arm/toolkit/rope/right_arm
	zone = BODY_ZONE_R_ARM
	slot = ORGAN_SLOT_RIGHT_ARM_AUG

/obj/item/organ/cyberimp/arm/toolkit/lighter/right_arm
	zone = BODY_ZONE_R_ARM
	slot = ORGAN_SLOT_RIGHT_ARM_AUG

/obj/item/organ/cyberimp/arm/toolkit/seclite/right_arm
	zone = BODY_ZONE_R_ARM
	slot = ORGAN_SLOT_RIGHT_ARM_AUG

/obj/item/organ/cyberimp/arm/toolkit/pillow/right_arm
	zone = BODY_ZONE_R_ARM
	slot = ORGAN_SLOT_RIGHT_ARM_AUG

/obj/item/organ/cyberimp/arm/toolkit/penfour/right_arm
	zone = BODY_ZONE_R_ARM
	slot = ORGAN_SLOT_RIGHT_ARM_AUG

/obj/item/organ/cyberimp/arm/toolkit/tape_recorder/right_arm
	zone = BODY_ZONE_R_ARM
	slot = ORGAN_SLOT_RIGHT_ARM_AUG

/obj/item/organ/cyberimp/arm/toolkit/foamforce_implant/right_arm
	zone = BODY_ZONE_R_ARM
	slot = ORGAN_SLOT_RIGHT_ARM_AUG

//S.A.Y.A ARMBLADES PORT FROM MONKESTATION 2.0 START

#define COMPANY_MURAMASA "上面印着<b>[span_blue("村正军工")]</b>的戳记。"

/obj/item/organ/cyberimp/arm/toolkit/armblade/shield
	name = "S.A.Y.A. 臂部防御系统植入体"
	desc = "一种盾式臂刃植入体，使用者可以牺牲机动性和攻击能力来格挡来袭的攻击。"
	items_to_create = list(/obj/item/melee/implantarmblade/shield)
	icon = 'modular_zubbers/icons/obj/implants/SAYA_armblade.dmi'
	icon_state = "shield_mantis"

/obj/item/organ/cyberimp/arm/toolkit/armblade/shield/left_arm
	zone = BODY_ZONE_L_ARM
	slot = ORGAN_SLOT_LEFT_ARM_AUG
	valid_zones = list(BODY_ZONE_L_ARM = ORGAN_SLOT_LEFT_ARM_AUG)

/obj/item/organ/cyberimp/arm/toolkit/armblade/shield/right_arm
	valid_zones = list(BODY_ZONE_R_ARM = ORGAN_SLOT_RIGHT_ARM_AUG)

/obj/item/organ/cyberimp/arm/toolkit/armblade/shield/emag_act(mob/user, obj/item/card/emag/emag_card)
	to_chat(user, span_notice("[src]猛地一颤，抵御了你的篡改！什么也没变。"))
	return FALSE

/obj/item/melee/implantarmblade/shield
	name = "S.A.Y.A. 臂部防御系统"
	desc = "一把由坚硬材料制成的耐用伸缩臂刃，刃面宽阔如盾。设计时牺牲了部分攻击能力和机动性以加强防护，主要配发给要员护卫。这是村正军工研制的众多战斗义体之一。"
	icon = 'modular_zubbers/icons/obj/implants/SAYA_armblade.dmi'
	icon_state = "shield_mantis"
	inhand_icon_state = "shield_mantis"
	lefthand_file = 'modular_zubbers/icons/obj/implants/swords_lefthand.dmi'
	righthand_file = 'modular_zubbers/icons/obj/implants/swords_righthand.dmi'
	block_sound = 'sound/items/weapons/block_shield.ogg'
	force = 12
	wound_bonus = 10
	armour_penetration = 15
	attack_speed = 10

/obj/item/melee/implantarmblade/shield/hit_reaction(mob/living/carbon/human/owner, atom/movable/hitby, attack_text = "这次攻击", final_block_chance = 0, damage = 0, attack_type = MELEE_ATTACK, damage_type = BRUTE)
	if(attack_type == OVERWHELMING_ATTACK)
		return FALSE

	if(attack_type == LEAP_ATTACK) //nowhere near big enough to actually stop someone from just tackling you down reliably, but even esword still have a chance
		final_block_chance -= 30

	if(attack_type == PROJECTILE_ATTACK) //not as big or resistant as a normal shield, you can still block some bullets but you shouldn't rely on it entirely
		final_block_chance -= 20

	final_block_chance = clamp(final_block_chance, 0, 100)

	return ..()

/obj/item/melee/implantarmblade/shield/Initialize(mapload)
	. = ..()
	AddElement(/datum/element/manufacturer_examine, COMPANY_MURAMASA)

/obj/item/melee/implantarmblade/shield/attack_self(mob/living/user)
	if(!user.has_status_effect(/datum/status_effect/shield_mantis_defense))
		if(!dual_saya_check(user))//Checks for if you have two saya armblades in your hands
			to_chat(user, span_warning("必须同时展开两把盾式臂刃才能进入防御姿态。"))
			return
		if(!do_after(user, 1.5 SECONDS, user, IGNORE_USER_LOC_CHANGE, extra_checks = CALLBACK(src, PROC_REF(dual_saya_check), user)))
			to_chat(user, span_warning("你的动作被打断了！"))
			return
		user.apply_status_effect(/datum/status_effect/shield_mantis_defense)
		to_chat(user, span_notice("你架起双臂的螳螂刃，摆出防御姿态。"))
		return
	user.remove_status_effect(/datum/status_effect/shield_mantis_defense)
	to_chat(user, span_notice("你停止用臂刃格挡。"))

/obj/item/melee/implantarmblade/shield/proc/dual_saya_check(mob/living/user)
	var/equipped_shields = 0
	for(var/obj/item/melee/implantarmblade/shield/saya in user.held_items)
		equipped_shields++
		if(equipped_shields >= 2)
			return TRUE
	return FALSE

/obj/item/melee/implantarmblade/shield/attack(mob/living/target, mob/living/user, list/modifiers, list/attack_modifiers)
	if(user.has_status_effect(/datum/status_effect/shield_mantis_defense))
		user.disarm(target, src)
		return TRUE
	else
		return ..()

/obj/item/melee/implantarmblade/shield/dropped(mob/user, silent = FALSE)
	. = ..()
	if(!isliving(user))
		return
	var/mob/living/living_user = user
	if(!living_user.has_status_effect(/datum/status_effect/shield_mantis_defense))
		return
	living_user.remove_status_effect(/datum/status_effect/shield_mantis_defense)

/datum/status_effect/shield_mantis_defense
	id = "mantis_defensive"
	alert_type = /atom/movable/screen/alert/status_effect/shield_mantis_defense
	tick_interval = STATUS_EFFECT_NO_TICK
	//storing held items for when it was applied
	var/list/active_sayas = list()

/datum/status_effect/shield_mantis_defense/on_apply()
	. = ..()
	for(var/obj/item/melee/implantarmblade/shield/saya in owner.held_items)
		saya.block_chance += 50
		active_sayas += saya
	owner.add_movespeed_modifier(/datum/movespeed_modifier/shield_blades)
	owner.balloon_alert_to_viewers("开始格挡！")
	RegisterSignal(owner, SIGNAL_ADDTRAIT(TRAIT_INCAPACITATED), PROC_REF(defense_check))
	RegisterSignal(owner, COMSIG_MOB_STATCHANGE, PROC_REF(defense_check))
	RegisterSignal(owner, COMSIG_LIVING_STATUS_UNCONSCIOUS, PROC_REF(defense_check))

/datum/status_effect/shield_mantis_defense/on_remove()
	. = ..()
	for(var/obj/item/melee/implantarmblade/shield/saya in active_sayas)
		saya.block_chance = initial(saya.block_chance) //Resets block chance for right and left hand
	owner.remove_movespeed_modifier(/datum/movespeed_modifier/shield_blades)
	owner.balloon_alert_to_viewers("停止格挡！")
	UnregisterSignal(owner, list(SIGNAL_ADDTRAIT(TRAIT_INCAPACITATED), COMSIG_MOB_STATCHANGE, COMSIG_LIVING_STATUS_UNCONSCIOUS))

/datum/status_effect/shield_mantis_defense/proc/defense_check()
	SIGNAL_HANDLER
	if(owner.stat >= HARD_CRIT || owner.IsUnconscious() || HAS_TRAIT_FROM(owner, TRAIT_INCAPACITATED, STAMINA))
		owner.remove_status_effect(/datum/status_effect/shield_mantis_defense)

/atom/movable/screen/alert/status_effect/shield_mantis_defense
	name = "防御姿态"
	desc = "你正用臂刃格挡近战攻击和投射物。格挡期间无法攻击，移动速度也会降低。"
	icon = 'modular_zubbers/icons/obj/implants/SAYA_armblade.dmi'
	icon_state = "shield_blade"

//blocking with blades slow you down
/datum/movespeed_modifier/shield_blades
	multiplicative_slowdown = 1.25

/obj/item/autosurgeon/saya_armblade
	desc = "一台装有 S.A.Y.A. 盾式臂刃植入体的自动手术器。"
	starting_organ = /obj/item/organ/cyberimp/arm/toolkit/armblade/shield
	uses = 1

/obj/item/autosurgeon/saya_armblade/r //left and right version to prevent the blueshield accidentally installing both on the same arm and needing surgery
	name = "右臂专用 S.A.Y.A. 自动手术器"
	desc = "一台装有 S.A.Y.A. 盾式臂刃的一次性自动手术器。可用螺丝刀取出植入体，但取出后无法装回。\
		侧面的标签说明，只有在左右臂各装上一枚相同的植入体，才能启用护盾功能。厂家接到多次投诉后，\
		将每台手术器都设定为只能用于指定的一侧手臂。这台用红色大字标着“右臂”。"
	starting_organ = /obj/item/organ/cyberimp/arm/toolkit/armblade/shield/right_arm

/obj/item/autosurgeon/saya_armblade/l
	name = "左臂专用 S.A.Y.A. 自动手术器"
	desc = "一台装有 S.A.Y.A. 盾式臂刃的一次性自动手术器。可用螺丝刀取出植入体，但取出后无法装回。\
		侧面的标签说明，只有在左右臂各装上一枚相同的植入体，才能启用护盾功能。厂家接到多次投诉后，\
		将每台手术器都设定为只能用于指定的一侧手臂。这台用红色大字标着“左臂”。"
	starting_organ = /obj/item/organ/cyberimp/arm/toolkit/armblade/shield/left_arm

#undef COMPANY_MURAMASA
//S.A.Y.A ARMBLADES PORT FROM MONKESTATION 2.0 END
