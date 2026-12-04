/datum/quirk/theobromine_intolerance
	name = "Theobromine Intolerance"
	desc = "你的身体无法正常代谢可可碱。食用可可制品会让毒素在体内积聚。"
	value = -1
	medical_record_text = "患者无法代谢可可碱，摄入过量可导致致命的毒素积聚。"
	gain_text = span_danger("你觉得还是别吃巧克力为妙。")
	lose_text = span_notice("你觉得来点巧克力再好不过了！")
	icon = FA_ICON_COOKIE_BITE
	mail_goodies = list(/obj/item/food/chocolatebar, /obj/item/reagent_containers/cup/glass/waterbottle/tea) //Tea to remove some of the toxins if you do eat chocolate.
	species_blacklist = list(SPECIES_VULP)

/datum/reagent/consumable/coco/on_mob_life(mob/living/carbon/affected_mob, seconds_per_tick, times_fired) //Turns out there's not that many foods labeled "chocolate" that actually contain cocoa but whatever
	. = ..()
	if(affected_mob.has_quirk(/datum/quirk/theobromine_intolerance))
		affected_mob.adjust_tox_loss(3 * seconds_per_tick)
