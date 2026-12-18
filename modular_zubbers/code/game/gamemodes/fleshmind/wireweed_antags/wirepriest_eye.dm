/mob/eye/wire_priest
	name = "线缆祭司之眼"
	real_name = "线缆祭司之眼"
	desc = "线缆祭司的眼睛，在降临前潜行于空间站各处。"
	icon = 'icons/mob/eyemob.dmi'
	icon_state = "marker"
	mouse_opacity = MOUSE_OPACITY_ICON
	move_on_shuttle = TRUE
	invisibility = INVISIBILITY_OBSERVER
	layer = FLY_LAYER
	plane = ABOVE_GAME_PLANE
	see_invisible = SEE_INVISIBLE_LIVING
	pass_flags = PASSBLOB
	faction = list(ROLE_WIRE_PRIEST)
	lighting_cutoff_red = 0
	lighting_cutoff_green = 40
	lighting_cutoff_blue = 30
	hud_type = /datum/hud/wire_eye
	// When you get forced to place the core, even when you don't like it.
	var/autoplace_max_time = WIREPRIEST_EYE_FORCE_SPAWN_TIME

/mob/eye/wire_priest/Initialize(mapload)
	. = ..()
	autoplace_max_time += world.time

/mob/eye/wire_priest/process(seconds_per_tick)
	. = ..()
	if(autoplace_max_time && world.time >= autoplace_max_time)
		var/turf/spawn_turf = wireweed_get_valid_loc()
		spawn_core_and_priest(spawn_turf)

/mob/eye/wire_priest/proc/spawn_core_and_priest(turf/spawn_turf)
	if(isnull(spawn_turf))
		spawn_turf = get_turf(src)
		if(!wireweed_is_valid_turf(spawn_turf)) // If we got one passed in, we force
			src.balloon_alert(src, "无法在此生成")
			return
	var/datum/antagonist/wire_corrupted/wire_priest/priest_datum = IS_WIREPRIEST(src) // 自定义修改：先验证祭司身份，失去身份后禁止生成核心
	if(!priest_datum) // 自定义修改：同时处理心智或反派身份已被移除的情况
		return
	var/obj/structure/fleshmind/structure/core/new_core = new(spawn_turf) // 自定义修改：身份验证通过后再创建核心
	var/mob/living/carbon/human/priest = new(spawn_turf)
	priest_datum.brain_jack = new_core.our_controller
	mind.transfer_to(priest)
	// 自定义修改：心智转移会自动应用反派能力，避免重复发放祭司装备和重复记录通行标志
	message_admins("[ADMIN_LOOKUPFLW(priest)]已化为实体线缆祭司。")
	qdel(src)

/mob/eye/wire_priest/Move(atom/newloc, direct, glide_size_override, update_dir)
	var/area/check_area = get_area(newloc)
	if(isgroundlessturf(newloc) || istype(check_area, /area/shuttle))
		return FALSE
	forceMove(newloc)
	return TRUE

/mob/eye/wire_priest/mind_initialize()
	. = ..()
	if(!mind.has_antag_datum(/datum/antagonist/wire_corrupted/wire_priest))
		mind.add_antag_datum(/datum/antagonist/wire_corrupted/wire_priest)

/datum/hud/wire_eye/initialize_screen_objects()
	. = ..()
	add_screen_object(/atom/movable/screen/wire_priest/spawn_core, HUD_BLOB_JUMP_TO_CORE)
