/obj/item/storage/belt/fannypack
	worn_icon_teshari = 'modular_zubbers/icons/mob/clothing/belts/belts_teshari.dmi'

/obj/item/storage/belt/debug
	name = "技师腰带"
	desc = "可容纳各种物品，具体而言最多能装 21 件。你大概不该拥有这个。"
	content_overlays = FALSE
	icon = 'modular_zubbers/icons/obj/clothing/belts/belts.dmi'
	icon_state = "bst_belt"
	worn_icon = 'modular_zubbers/icons/mob/clothing/belts/belts.dmi'
	worn_icon_state = "bst_belt"
	worn_icon_teshari = 'modular_zubbers/icons/mob/clothing/belts/belts_teshari.dmi'
	resistance_flags = INDESTRUCTIBLE|LAVA_PROOF|FIRE_PROOF|UNACIDABLE|ACID_PROOF
	strip_delay = 60 SECONDS
	w_class = WEIGHT_CLASS_TINY

	preload = FALSE
	storage_type = /datum/storage/bluespace_belt

/obj/item/storage/belt/debug/PopulateContents()
	new /obj/item/screwdriver/power/debug(src)
	new /obj/item/crowbar/power/debug(src)
	new /obj/item/weldingtool/experimental/debug(src)
	new /obj/item/multitool/abductor/debug(src)
	new /obj/item/construction/rcd/combat/admin(src)
	new /obj/item/pipe_dispenser/bluespace(src)
	new /obj/item/holosign_creator/atmos(src)
	new /obj/item/extinguisher/advanced(src)
	new /obj/item/analyzer/ranged(src)
	new /obj/item/radio/admin(src)

/datum/storage/mothpack
	max_slots = 3
	max_specific_storage = WEIGHT_CLASS_SMALL
	silent = TRUE

/obj/item/storage/belt/mothpack/hyutopi_plush
	name = "月光蛾毛绒玩偶腰包"
	desc = "这只带着焦糊味的玩偶，活像某位嗜吃浆果口袋饼、总也睡不够、时不时还抽动一下的蛾人小伙。\
	和本尊一样，无论你多么疼爱它，它大概都不太懂得怎么回应。\
	解开翅膀下的搭扣，就能找到一个小小的储物袋。"
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	lefthand_file = 'modular_zubbers/icons/mob/inhands/items/plushes_lefthand.dmi'
	righthand_file = 'modular_zubbers/icons/mob/inhands/items/plushes_righthand.dmi'
	icon_state = "hyutopi-plush"
	inhand_icon_state = "hyuplush"
	worn_icon = 'modular_zubbers/icons/mob/clothing/belts/belts.dmi'
	worn_icon_state = "hyuplushworn"
	storage_type = /datum/storage/mothpack

/obj/item/storage/belt/mothpack/astra_plush
	name = "星尘蛾毛绒玩偶腰包"
	desc = "这只玩偶酷似某位蛾人姑娘。每当你想找人倾诉，她总愿意竖起触角听你说话。\
	它身上似乎撒满了亮粉，轻轻一蹭就掉得到处都是。\
	解开翅膀下的搭扣，就能找到一个小小的储物袋。"
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	lefthand_file = 'modular_zubbers/icons/mob/inhands/items/plushes_lefthand.dmi'
	righthand_file = 'modular_zubbers/icons/mob/inhands/items/plushes_righthand.dmi'
	icon_state = "astra-plush"
	inhand_icon_state = "astraplush"
	worn_icon = 'modular_zubbers/icons/mob/clothing/belts/belts.dmi'
	worn_icon_state = "astraplushworn"
	storage_type = /datum/storage/mothpack
