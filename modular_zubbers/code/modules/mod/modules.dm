/obj/item/mod/module/mind_swap
	name = "MOD 神经转移模块"
	desc = "交换 MOD 穿着者与辅助 AI 的神经通路。"
	removable = FALSE
	module_type = MODULE_ACTIVE
	//Who's in control of the wearer's body
	var/ai_control = FALSE
	//Ckey of the original AI
	var/ai_key
	//Ckey of the original wearer
	var/wearer_key
	cooldown_time = 30 SECONDS
	custom_materials = list(
		/datum/material/iron = HALF_SHEET_MATERIAL_AMOUNT,
		/datum/material/diamond = SMALL_MATERIAL_AMOUNT * 5,
	)
/// Various checks for if the necessary conditions are met to allow the module to be activated - Clients present essentially.
/obj/item/mod/module/mind_swap/on_select()
	if(!mod.ai_assistant)
		balloon_alert(mod.wearer, "没有 AI 在场")
		return

	if(!mod.wearer?.client) // 自定义修改：没有穿戴者时阻止意识交换
		balloon_alert(mod.ai_assistant, "宿主无响应")
		return
	//We check here if there is a client for the AI, if not, we check if its a silicon/AI as it could be in a shell. If it is, and it is in a shell, we undeploy the shell and continue.
	if(isnull(mod.ai_assistant.client))
		if(isAI(mod.ai_assistant))
			var/mob/living/silicon/ai/suit_ai = mod.ai_assistant
			if(!suit_ai.deployed_shell)
				balloon_alert(mod.wearer, UNLINT("AI 无响应"))
				return
			suit_ai.deployed_shell.undeploy()
		if(!mod.ai_assistant?.client) // 自定义修改：阻止外壳回收后仍离线的助手参与意识交换
			return // 自定义修改：保留穿戴者当前的控制权
	if(!ai_control) // 自定义修改：每次开始交换前重新记录当前助手，避免使用上一个助手的账号
		ai_key = mod.ai_assistant?.key
		// 自定义修改：仅在尚未交换时记录穿戴者，保留复原所需的原始账号
		wearer_key = mod.wearer.key

	return ..()

/obj/item/mod/module/mind_swap/on_activation()
	swap_minds()

/obj/item/mod/module/mind_swap/on_deactivation(mob/activator, display_message, deleting) // 自定义修改：对齐模块停用回调的参数
	if(ai_control) // 自定义修改：部件先停用时避免再交换一次
		swap_minds() // 自定义修改：只复原已经交换的意识
///Saves the ckeys of the wearer and the AI so they can be used when swapping minds.
/obj/item/mod/module/mind_swap/on_part_activation()
	ai_key = mod.ai_assistant?.key
	wearer_key = mod.wearer.key
	ai_control = FALSE

///Resets the players when the suit is depowered so they aren't permanently stuck.
/obj/item/mod/module/mind_swap/on_part_deactivation(deleting = FALSE)
	if(ai_control) // 自定义修改：仅在助手控制穿戴者时复原，避免误触发首次交换
		swap_minds()
/obj/item/mod/module/mind_swap/proc/swap_minds(mob/living/silicon/ai/suit_ai = mod.ai_assistant) // 自定义修改：强制停用也要处理正在使用外壳的辅助 AI
	if(istype(suit_ai) && suit_ai.deployed_shell) // 自定义修改：个人 AI 没有可回收的外壳
		suit_ai.disconnect_shell() // 自定义修改：先让心智回到主机再归还控制权
	if(!mod.ai_assistant || !mod.wearer) // 自定义修改：部件拆除后跳过失效的交换目标
		if(ai_control && wearer_key && mod.wearer) // 自定义修改：助手离开时仅在控制权已交换的情况下恢复穿戴者
			mod.wearer.key = wearer_key // 自定义修改：避免访问已移除的助手并将穿戴者留在幽灵状态
		return
	mod.wearer.ghostize(FALSE)
	mod.ai_assistant.ghostize(FALSE)
	if(ai_control)
		mod.wearer.key = wearer_key
		mod.ai_assistant.key = ai_key
	else
		mod.wearer.key = ai_key
		mod.ai_assistant.key = wearer_key
	ai_control = !ai_control

