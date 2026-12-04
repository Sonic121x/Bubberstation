#define CHARGE_PER_TICK 3
/obj/item/organ/stomach/protean
	name = "重构厂"
	desc = "一座极其脆弱的工厂，用于回收材料并制造更多纳米机器人质量体。它是让崩溃的普罗蒂安完成修复过程所必需的；既可以作为模块装入外骨骼，也可以作为器官植入。"
	icon = PROTEAN_ORGAN_SPRITE
	icon_state = "refactory"
	organ_flags = ORGAN_ROBOTIC | ORGAN_NANOMACHINE
	organ_traits = list(TRAIT_ROCK_EATER)
	custom_premium_price = PAYCHECK_COMMAND * 2
	COOLDOWN_DECLARE(starving_message)
	/// If we're on low power mode
	var/low_power = FALSE
	/// If we're folded up into our suit
	var/folded = FALSE
	var/converting_metal = FALSE

/obj/item/organ/stomach/protean/on_life(seconds_per_tick, times_fired)
	for(var/datum/reagent/consumable/food in reagents.reagent_list) // Will only process materials
		if(istype(food, /datum/reagent/consumable/nutriment/mineral))
			continue
		food.nutriment_factor = 0

	. = ..()

	if(!istype(owner.dna.species, /datum/species/protean))
		return

	var/base_hunger = low_power ? 0.5 : 1 // Low power halves hunger, but disables healing
	hunger_modifier = folded ? 0 : base_hunger

	if(isnull(owner.client)) // So we dont die from afk/crashing out
		return

	if(owner.nutrition < NUTRITION_LEVEL_STARVING && !folded)
		owner.adjust_brute_loss(1, forced = TRUE)
		owner.adjust_fire_loss(1, forced = TRUE)
		if(COOLDOWN_FINISHED(src, starving_message))
			to_chat(owner, span_danger("你快饿死了！赶紧找些金属吃！"))
			owner.add_or_update_variable_movespeed_modifier(/datum/movespeed_modifier/protean_slowdown, multiplicative_slowdown = 2)
			COOLDOWN_START(src, starving_message, 20 SECONDS)
		return
	else
		owner.remove_movespeed_modifier(/datum/movespeed_modifier/protean_slowdown)

	if(owner.nutrition < NUTRITION_LEVEL_VERY_HUNGRY)
		return

	var/datum/species/protean/species = owner.dna.species
	var/obj/item/stock_parts/power_store/cell/power_cell = species.species_modsuit?.get_cell() // 自定义修改：外骨骼缺失时仍可处理重构厂的营养代谢
	if(converting_metal)
		if(!power_cell?.chargerate) // 自定义修改：电池缺失或无法充电时停止转换，避免按零效率扣除营养
			converting_metal = !converting_metal
		else // 100 percent is 1 kj per point of nutrition.
			var/efficency = power_cell.chargerate / 20000
			var/round_off = clamp((power_cell.maxcharge - power_cell.charge) / 10000, 0, 1)
			var/charge_amount = round(CHARGE_PER_TICK * efficency * round_off, 0.1) // If the cell is full, only fill tiny amounts
			power_cell.give(charge_amount * 1000)
			owner.nutrition -= charge_amount / efficency // Nutrition always drains the same amount. Reverse the division

	var/healing_amount = -2
	var/health_range = owner.health / owner.maxHealth
	switch(health_range)
		if(-INFINITY to 0.3)
			healing_amount *= 1.5
		if(0.3 to 0.7)
			healing_amount *= 1 // Multiply by 1 to show that this is the default value
		if(0.7 to INFINITY)
			healing_amount *= 0.5

	if(owner.get_brute_loss() > 0)
		owner.adjust_brute_loss(healing_amount, forced = TRUE)
		owner.nutrition += healing_amount * 2.5
	if(owner.get_fire_loss() > 0)
		owner.adjust_fire_loss(healing_amount, forced = TRUE)
		owner.nutrition += healing_amount * 2.5
	if(owner.blood_volume < BLOOD_VOLUME_NORMAL)
		owner.blood_volume += 3
		owner.nutrition -= 9
#undef CHARGE_PER_TICK
