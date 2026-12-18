// DYNAMIC (If we ever use it)
/datum/dynamic_ruleset/midround/from_ghosts/wire_priest
	name = "Wire Priest"
	config_tag = "wire_priest"
	preview_antag_datum = /datum/antagonist/wire_corrupted/wire_priest

	midround_type = LIGHT_MIDROUND
	pref_flag = ROLE_WIRE_PRIEST
	ruleset_flags = RULESET_INVADER

	weight = 0 // We don't want it to spawn naturally, it gets handled by our own code.
	min_pop = 35

// STORYTELLERS
/datum/round_event_control/wire_priest
	name = "Spawn Wire Priest"
	typepath = /datum/round_event/ghost_role/wire_priest
	max_occurrences = 0
	weight = 0
	earliest_start = 30 MINUTES
	min_players = 35
	category = EVENT_CATEGORY_INVASION
	description = "一名线缆祭司将协助正在入侵空间站的线缆蔓扩张。"
	tags = list(TAG_COMBAT, TAG_OUTSIDER_ANTAG)
	track = EVENT_TRACK_GHOSTSET

/datum/round_event/ghost_role/wire_priest/spawn_role()
	var/mob/chosen_one = SSpolling.poll_ghost_candidates(check_jobban = ROLE_WIRE_PRIEST, role = ROLE_WIRE_PRIEST, role_name_text = role_name, amount_to_pick = 1, alert_pic = /obj/structure/fleshmind/structure/core)
	if(isnull(chosen_one))
		return NOT_ENOUGH_PLAYERS
	var/datum/mind/player_mind = new /datum/mind(chosen_one.key)
	player_mind.active = TRUE

	var/spawn_location
	var/obj/structure/fleshmind/structure/core/core = length(GLOB.fleshmind_cores) ? pick(GLOB.fleshmind_cores) : null // 自定义修改：幽灵招募期间核心被摧毁时避免从空列表抽取
	var/datum/fleshmind_controller/controller = core?.our_controller // 自定义修改：没有可用核心时交由下方的生成位置检查处理
	if(core)
		spawn_location = core.loc
	if(isnull(spawn_location))
		return MAP_ERROR

	if(isnull(controller))
		stack_trace("线缆祭司事件生成失败，核心缺少血肉心智控制器！")
		return EVENT_CANT_RUN

	var/mob/living/carbon/human/priest = new(spawn_location)
	priest.PossessByPlayer(chosen_one.key)
	priest.client?.prefs?.safe_transfer_prefs_to(priest)
	var/datum/antagonist/wire_corrupted/wire_priest/priest_datum = new()
	priest_datum.brain_jack = controller
	priest.mind.add_antag_datum(priest_datum)
	spawned_mobs += priest

	message_admins("事件将[ADMIN_LOOKUPFLW(priest)]转化为线缆祭司。")
	priest.log_message("由事件生成，身份为线缆祭司。", LOG_GAME)

	return SUCCESSFUL_SPAWN

/datum/round_event/ghost_role/wire_priest
	minimum_required = 1
	fakeable = FALSE
	role_name = "线缆祭司"
