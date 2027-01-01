/datum/map_template/ruin/moon
	prefix = "_maps/RandomRuins/MoonRuins/"
	cost = 1
	allow_duplicates = FALSE

/datum/map_template/ruin/moon/surface
	ruin_type = ZTRAIT_MOONSTATION_SURFACE_RUINS
	default_area = /area/moonstation/surface/unexplored

/datum/map_template/ruin/moon/underground
	ruin_type = ZTRAIT_MOONSTATION_RUINS
	default_area = /area/moonstation/underground/unexplored

/datum/map_template/ruin/moon/surface/shatter
	id = "sand_shatter"
	suffix = "sand_shatter.dmm"
	name = "Moon-Surface Shattered Temple Fragment"
	description = "一座早已消失的古老神殿留下的残垣断壁，勉强能让人躲避风沙。"

/datum/map_template/ruin/moon/underground/cazador_nest
	id = "cazador_nest"
	suffix = "cazador_nest.dmm"
	name = "Moon-Underground Cazador Nest"
	description = "卡萨多在月球站地下筑起的巢穴。已经有人在这里丧命。"
