/datum/quirk/cursekin
	name = "Cursekin"
	desc = "你身负可怕的诅咒，能变身为狼人！代价是你的身体会排斥一切人造植入物和合成器官。"
	gain_text = span_warning("你感到遥远的月光洒在皮肤上，心中一阵烦躁。")
	lose_text = span_notice("月神的光芒渐渐消退……")
	medical_record_text = "患者身负诅咒，症状与传说中的狼人症极为相似。"
	value = 0
	icon = FA_ICON_PAW
	quirk_flags = QUIRK_HUMAN_ONLY
	mob_trait = TRAIT_LYCAN
	species_blacklist = list(SPECIES_PROTEAN, SPECIES_SYNTH, SPECIES_LYCAN)
	var/last_slot
	var/to_text = "%OWNER仰天长嚎，%PRONOUN身躯迅速膨胀，化作一头凶兽"
	var/from_text = "%OWNER的身形逐渐缩小，%PRONOUN皮毛也随之褪去"
	var/to_human_sfx = 'modular_zubbers/code/modules/customization/species/lycans/transform.ogg'
	var/to_lycan_sfx = 'modular_zubbers/code/modules/customization/species/lycans/transform.ogg'
	var/datum/action/cooldown/spell/beast_form/action

/datum/quirk/cursekin/New()
	. = ..()

	action = new /datum/action/cooldown/spell/beast_form(src)

/datum/quirk_constant_data/cursekin
	associated_typepath = /datum/quirk/cursekin
	customization_options = list(/datum/preference/numeric/cursekin_char_slot, /datum/preference/choiced/cursekin_sfx, /datum/preference/text/cursekin_transform_text, /datum/preference/text/cursekin_detransform_text)

/datum/quirk/cursekin/add(client/client_source) // 自定义修改：由父类确认授予成功并补齐持有者客户端后再设置变身偏好
	. = ..()

	try_getting_slot(client_source)

	quirk_holder.AddElement(/datum/element/inorganic_rejection) // 自定义修改：将无机排斥绑定到已确认的怪癖持有者
	action.Grant(quirk_holder) // 自定义修改：给当前怪癖持有者授予变身动作

	if (client_source?.prefs) // 自定义修改：尚未加载偏好时使用默认变身文本和音效
		to_text = client_source.prefs.read_preference(/datum/preference/text/cursekin_transform_text)
		from_text = client_source.prefs.read_preference(/datum/preference/text/cursekin_detransform_text)
		to_human_sfx = client_source.prefs.read_preference(/datum/preference/choiced/cursekin_sfx)
		to_lycan_sfx = client_source.prefs.read_preference(/datum/preference/choiced/cursekin_sfx)

/datum/quirk/cursekin/remove_from_current_holder(quirk_transfer = FALSE) // 自定义修改：移除怪癖前先复原，确保状态清理仍可取到咒裔的原角色槽位
	leave_beast_form() // 自定义修改：在持有者的怪癖列表清理前退出变身

	quirk_holder.RemoveElement(/datum/element/inorganic_rejection)
	action.Remove(quirk_holder)

	. = ..() // 自定义修改：完成复原后由父类清理怪癖和持有者引用
	last_slot = null

/// A delayed getter for the current slot of the mob. Used because theres no easy way to access the client when a mob is spawend...
/datum/quirk/cursekin/proc/try_getting_slot(client/client_source)
	if (last_slot || !client_source?.prefs) // 自定义修改：无客户端时跳过存档读取，保留默认变身设置
		return

	last_slot = client_source.prefs.default_slot // 自定义修改：直接读取当前角色槽位，兼容无存档的客户端

/datum/quirk/cursekin/proc/enter_beast_form()
	quirk_holder.apply_status_effect(/datum/status_effect/beast_form)

/datum/quirk/cursekin/proc/leave_beast_form()
	quirk_holder.remove_status_effect(/datum/status_effect/beast_form)

/datum/quirk/cursekin/proc/toggle_beast_form(mob/user)
	if(!user)
		return
	if(user.has_status_effect(/datum/status_effect/beast_form))
		leave_beast_form()
	else
		if (HAS_TRAIT(user, TRAIT_MANSUS_INHIBITION))
			user.balloon_alert(user, "受抑制时无法变身！")
			return
		enter_beast_form()
