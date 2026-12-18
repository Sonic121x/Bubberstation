/datum/uplink_item/lycan_booster
	name = "狼人化增幅剂"
	desc = "这种由纳米机器人和某种“邪气”调配而成的先进混合物，能大幅提升咒裔在 \
	狼人形态下的战斗力，增强伤害抗性、警棍抗性和再生能力，让利爪更加锋利，还能让你精通体能。"
	cost = 20
	item = /obj/item/lycan_booster
	surplus = 0
	category = /datum/uplink_category/dangerous
	refundable = TRUE

/obj/item/lycan_booster
	name = "狼人化增幅剂"
	desc = "这种由纳米机器人和某种“邪气”调配而成的先进混合物，能大幅提升咒裔在 \
	狼人形态下的战斗力，增强伤害抗性、警棍抗性和再生能力，让利爪更加锋利，并带来其他多种提升。 \
	此外还能让你精通体能。"
	icon = 'icons/obj/medical/syringe.dmi'
	icon_state = "dnainjector"
	inhand_icon_state = "dnainjector"
	worn_icon_state = "pen"
	lefthand_file = 'icons/mob/inhands/equipment/medical_lefthand.dmi'
	righthand_file = 'icons/mob/inhands/equipment/medical_righthand.dmi'
	throw_speed = 3
	throw_range = 5
	w_class = WEIGHT_CLASS_TINY

/obj/item/lycan_booster/attack_self(mob/user, modifiers)
	. = ..()

	if (!ishuman(user))
		return

	var/mob/living/carbon/human/human_user = user

	if (!human_user.get_quirk(/datum/quirk/cursekin))
		to_chat(human_user, span_warning("你感觉自己目前的身体承受不了这种增幅剂。"))
		return

	to_chat(human_user, span_bolddanger("血清注入体内，你开始感到自己与身上的狼人诅咒从未如此契合。你的爪子变得锋利，牙齿也变长了……"))
	human_user.add_gaian_physique()

	qdel(src)

/mob/living/carbon/human/proc/add_gaian_physique()
	ADD_TRAIT(src, TRAIT_GAIAN_PHYSIQUE, SPECIES_TRAIT)

	balloon_alert(src, "狼人形态已强化")
	to_chat(src, span_boldnotice("你的狼人形态现在能抵抗伤害与警棍，并且不受伤害减速影响。此外，你的徒手攻击致命得多，对被抓住的对手更是强得离谱。可以考虑去弄一副抓握手套。"))
	emote("growl")

	mind?.adjust_experience(/datum/skill/athletics, SKILL_EXP_MASTER, FALSE)
