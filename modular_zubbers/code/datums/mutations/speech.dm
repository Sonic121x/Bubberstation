/datum/mutation/uwu
	name = "卖萌化"
	desc = "一种让受影响者说话过分可爱的突变。"
	locked = TRUE
	instability = NEGATIVE_STABILITY_MINI
	quality = MINOR_NEGATIVE
	text_gain_indication = span_notice("你想喵一声……")
	text_lose_indication = span_notice("想喵叫的冲动消失了。")
	var/static/list/language_mutilation = list(
		"r" = "w",
		"l" = "w",
		"na" = "nya",
		"Na" = "Nya",
		"ne" = "nye",
		"Ne" = "Nye",
		"ni" = "nyi",
		"Ni" = "Nyi",
		"no" = "nyo",
		"No" = "Nyo",
		"nu" = "nyu",
		"Nu" = "Nyu",
		"thank" = "fank",
		"Thank" = "Fank",
		"R" = "W",
		"L" = "W",
		"NA" = "NYA",
		"NE" = "NYE",
		"NI" = "NYE",
		"NO" = "NYO",
		"NU" = "NYU",
		"THANK" = "FANK"
		)

/datum/mutation/uwu/New(datum/mutation/copymut)
	. = ..()
	AddComponent(/datum/component/speechmod, replacements = language_mutilation)
