/datum/round_event_control/anomaly/anomaly_metacarp
	name = "异常：维度鲤鱼"
	typepath = /datum/round_event/anomaly/anomaly_metacarp

	min_players = 24
	max_occurrences = 5
	weight = 4
	description = "生成一条会不断召唤其他太空鲤鱼的维度鲤鱼。"
	min_wizard_trigger_potency = 0
	max_wizard_trigger_potency = 2
	tags = list(TAG_COMBAT, TAG_NPC_ANTAG)

/datum/round_event/anomaly/anomaly_metacarp
	start_when = ANOMALY_START_MEDIUM_TIME
	announce_when = ANOMALY_ANNOUNCE_MEDIUM_TIME

	//metacarp are not technically anomalies, so this needs custom make_anomaly logic
	anomaly_path = null

/datum/round_event/anomaly/anomaly_metacarp/make_anomaly(turf/anomaly_turf)
	return new /mob/living/basic/carp/metacarp(anomaly_turf)

/datum/round_event/anomaly/anomaly_metacarp/announce(fake)
	if(isnull(impact_area))
		impact_area = placer.findValidArea()
	priority_announce("检测到跨维度异常实体。信号来自[ANOMALY_ANNOUNCE_MEDIUM_TEXT] [chinese_area_display(impact_area) || "未知区域"]。\n\n建议安保人员攻击该实体，使其失稳。\n待实体失稳后，请科研人员使用异常体中和器进行处置。", "异常警报", ANNOUNCER_ANOMALIES)
