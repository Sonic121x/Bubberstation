/datum/species/protean
	COOLDOWN_DECLARE(transform_cooldown)
/datum/species/protean/ui_interact(mob/user, datum/tgui/ui)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "ProteanUI", "普罗蒂安界面")
		ui.open()

/datum/species/protean/ui_data(mob/user)
	var/data = list()
	var/obj/item/stock_parts/power_store/cell = species_modsuit?.get_cell()
	var/obj/item/organ/stomach/protean/stomach = owner.get_organ_slot(ORGAN_SLOT_STOMACH)
	var/can_convert = FALSE
	if(istype(stomach) && cell?.chargerate) // 自定义修改：仅在装有重构厂和可充电电池时启用转换按钮
		can_convert = TRUE

	data["metal"] = get_metal()
	data["metal_max"] = max_metal()
	data["low_power"] = owner?.has_status_effect(/datum/status_effect/protean_low_power_mode)
	data["lock"] = species_modsuit?.modlocked
	data["icon"] = species_modsuit?.icon
	data["icon_state"] = species_modsuit?.icon_state
	data["transform"] = species_modsuit?.wearer?.GetComponent(/datum/component/transformation)
	data["assimilated"] = !isnull(species_modsuit?.stored_modsuit)
	data["is_owner"] = user == owner
	data["cell_charge"] = cell?.charge
	data["cell_max_charge"] = cell?.maxcharge
	data["charge_rate"] = cell?.chargerate
	data["can_convert"] = can_convert
	data["actively_converting"] = istype(stomach) ? stomach.converting_metal : FALSE
	return data

/datum/species/protean/ui_status(mob/user) // Protean's UI
	if(user == owner)
		return UI_INTERACTIVE
	. = ..()

/datum/species/protean/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	. = ..()
	if(.)
		return
	switch(action)
		if("lock")
			owner.lock_suit()
		if("openui")
			species_modsuit.ui_interact(usr)
		if("power")
			owner.low_power()
		if("transform")
			owner.suit_transformation(owner == usr ? FALSE : TRUE) // Others can force the protean to fold.
		if("heal")
			owner.protean_heal()
		if("eject_modsuit")
			if(usr != owner)
				return TRUE
			if(!species_modsuit?.stored_modsuit)
				owner.balloon_alert(owner, "没有已同化的外骨骼")
				return TRUE
			INVOKE_ASYNC(src, PROC_REF(eject_stored_modsuit))
		if("protean_transform")
			if(COOLDOWN_FINISHED(src, transform_cooldown)) // Anti-spam
				COOLDOWN_START(src, transform_cooldown, 1 SECONDS)
				if(isnull(species_modsuit.wearer))
					to_chat(owner, span_warning("需要有人穿上外骨骼才能变形！"))
					return
				var/component = species_modsuit.wearer.GetComponent(/datum/component/transformation)
				if(component)
					playsound(owner, 'sound/machines/click.ogg', 25)
					UnregisterSignal(species_modsuit, COMSIG_ITEM_PRE_UNEQUIP)
					qdel(component)
				else if(species_modsuit.wearer == owner)
					to_chat(owner, span_notice("你看起来已经是你自己了！"))
				else
					playsound(owner, 'sound/machines/click.ogg', 25)
					species_modsuit.wearer.AddComponent(/datum/component/transformation, source = owner)
					RegisterSignal(species_modsuit, COMSIG_ITEM_PRE_UNEQUIP, PROC_REF(protean_transform_unequip))
		if("convert")
			toggle_convert()
	return TRUE

/datum/species/protean/proc/toggle_convert()
	var/obj/item/organ/stomach/protean/stomach = owner.get_organ_slot(ORGAN_SLOT_STOMACH)
	playsound(owner, 'sound/machines/click.ogg', 25)
	if(!istype(stomach)) // 自定义修改：防止把其他类型的胃当作重构厂操作
		to_chat(owner, span_warning("你没有重构厂！"))
		return
	var/obj/item/stock_parts/power_store/cell/cell = species_modsuit?.get_cell() // 自定义修改：允许外骨骼缺失时安全处理转换请求
	if(!cell?.chargerate) // 自定义修改：电池缺失或不可充电时忽略转换请求
		return
	stomach.converting_metal = !stomach.converting_metal

/datum/species/protean/proc/eject_stored_modsuit()
	to_chat(owner, span_notice("你开始把 [species_modsuit.stored_modsuit] 从体内抽出。"))
	if(!do_after(owner, 5 SECONDS))
		return
	if(!species_modsuit?.stored_modsuit)
		return
	unassimilate_modsuit(owner)

/datum/species/protean/proc/protean_transform_unequip(/obj/item/source)
	SIGNAL_HANDLER

	var/component = species_modsuit.wearer.GetComponent(/datum/component/transformation)
	if(component)
		UnregisterSignal(species_modsuit, COMSIG_ITEM_PRE_UNEQUIP)
		qdel(component)

/datum/action/protean
	name = "普罗蒂安界面"
	desc = "<b>左键</b>打开普罗蒂安界面。<br><b>右键</b>切换外骨骼变形。"
	button_icon = 'icons/obj/clothing/modsuit/mod_clothing.dmi'
	button_icon_state = "standard-control-sealed"

/datum/action/protean/Trigger(mob/clicker, trigger_flags)
	var/mob/living/carbon/owner = clicker
	var/datum/species/protean/species = owner?.dna.species
	if(!istype(species))
		return FALSE
	if(trigger_flags & TRIGGER_SECONDARY_ACTION)
		species.owner.suit_transformation()
		return ..()
	species.owner.protean_main_ui()
	return TRUE

/datum/species/protean/proc/get_metal()
	if(isnull(owner))
		return 0
	return owner.nutrition

/datum/species/protean/proc/max_metal()
	if(isnull(owner))
		return 1
	return NUTRITION_LEVEL_FULL


