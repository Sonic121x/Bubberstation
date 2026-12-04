//Title Capitalization for names please!!!

/*
*	BOOZE
*/

/datum/loadout_item/pocket_items/wine //Beer is already available, so why not wine? Stay classy while drinking on the job.
	name = "葡萄酒瓶"
	item_path = /obj/item/reagent_containers/cup/glass/bottle/wine

/*
*	OTHER
*/

/datum/loadout_item/pocket_items/royalzippo //donator item for UltimariFox, available for all
	name = "皇家芝宝打火机"
	item_path = /obj/item/lighter/royal

/datum/loadout_item/pocket_items/pocketwatch //The Hypnowatch, but uncracked, with the ability to tell time. Best of both worlds!
	name = "怀表"
	item_path = /obj/item/clothing/accessory/pocketwatch

/datum/loadout_item/pocket_items/table_clock
	name = "座钟"
	item_path = /obj/item/table_clock

/datum/loadout_item/pocket_items/cigarettesleary
	name = "心智破坏香烟"
	item_path = /obj/item/storage/fancy/cigarettes/cigpack_mindbreaker

/datum/loadout_item/pocket_items/paintingprinter
	name = "即时绘画打印机"
	item_path = /obj/item/modular_computer/mini_painting_printer

/datum/loadout_item/pocket_items/protean_match
	name = "普罗蒂安配对狗牌"
	item_path = /obj/item/clothing/accessory/dogtags/protean_match
	blacklisted_species = list(SPECIES_SNAIL) //They can't wear proteans
	blacklisted_roles = list(JOB_PRISONER) //no, prisoners do not get a spaceproof suit

/*
*	FLAGS
*/

/datum/loadout_item/pocket_items/gaypride
	name = "彩虹旗"
	item_path = /obj/item/sign/flag/pride/gay

/datum/loadout_item/pocket_items/acepride
	name = "无性恋旗"
	item_path = /obj/item/sign/flag/pride/ace

/datum/loadout_item/pocket_items/bipride
	name = "双性恋旗"
	item_path = /obj/item/sign/flag/pride/bi

/datum/loadout_item/pocket_items/lesbianpride
	name = "女同性恋旗"
	item_path = /obj/item/sign/flag/pride/lesbian

/datum/loadout_item/pocket_items/panpride
	name = "泛性恋旗"
	item_path = /obj/item/sign/flag/pride/pan

/datum/loadout_item/pocket_items/transpride
	name = "跨性别旗"
	item_path = /obj/item/sign/flag/pride/trans

/datum/loadout_item/pocket_items/flag_galfed //sprites by Crumpaloo
	name = "银河联邦旗"
	item_path = /obj/item/sign/flag/galfed

/*
*	NIF LENSES
*/

/datum/loadout_item/pocket_items/nif_hud_adapter
	name = "探视镜适配器"
	item_path = /obj/item/nif_hud_adapter

/datum/loadout_item/pocket_items/nif_disk_med
	name = "医疗探视镜磁盘"
	item_path = /obj/item/disk/nifsoft_uploader/med_hud
	restricted_roles = list(ALL_JOBS_MEDICAL, JOB_GENETICIST)

/datum/loadout_item/pocket_items/nif_disk_diag
	name = "诊断探视镜磁盘"
	item_path = /obj/item/disk/nifsoft_uploader/diag_hud
	restricted_roles = list(ALL_JOBS_SCIENCE)

/datum/loadout_item/pocket_items/nif_disk_sec
	name = "安保探视镜磁盘"
	item_path = /obj/item/disk/nifsoft_uploader/sec_hud
	restricted_roles = list(ALL_JOBS_SEC, ALL_JOBS_DEPT_GUARDS, JOB_BLUESHIELD)

/datum/loadout_item/pocket_items/nif_disk_permit
	name = "许可探视镜磁盘"
	item_path = /obj/item/disk/nifsoft_uploader/permit_hud
	restricted_roles = list(ALL_JOBS_CARGO)

/datum/loadout_item/pocket_items/nif_disk_sci
	name = "科研探视镜磁盘"
	item_path = /obj/item/disk/nifsoft_uploader/sci_hud
	restricted_roles = list(ALL_JOBS_SCIENCE, JOB_CHEMIST)

/datum/loadout_item/pocket_items/nif_disk_meson
	name = "介子探视镜磁盘"
	item_path = /obj/item/disk/nifsoft_uploader/meson_hud
	restricted_roles = list(ALL_JOBS_CARGO, ALL_JOBS_ENGINEERING)

/*
*	LUNCHBOX
*/

/datum/loadout_item/pocket_items/lunchbox_nanotrasen
	name = "纳米传讯午餐盒"
	item_path = /obj/item/storage/lunchbox/nanotrasen

/datum/loadout_item/pocket_items/lunchbox_medical
	name = "医疗午餐盒"
	item_path = /obj/item/storage/lunchbox/medical

/datum/loadout_item/pocket_items/lunchbox_bunny
	name = "兔子午餐盒"
	item_path = /obj/item/storage/lunchbox/bunny

/datum/loadout_item/pocket_items/lunchbox_corgi
	name = "柯基午餐盒"
	item_path = /obj/item/storage/lunchbox/corgi

/datum/loadout_item/pocket_items/lunchbox_heart
	name = "心形午餐盒"
	item_path = /obj/item/storage/lunchbox/heart

/datum/loadout_item/pocket_items/lunchbox_safetymoth
	name = "安全蛾午餐盒"
	item_path = /obj/item/storage/lunchbox/safetymoth

/datum/loadout_item/pocket_items/lunchbox_amongus
	name = "可疑的红色午餐盒"
	item_path = /obj/item/storage/lunchbox/amongus

/// Lustwish stuff

/datum/loadout_item/pocket_items/lustwish_theme
	name = "欲愿 MOD 外部装甲板"
	item_path = /obj/item/mod/construction/plating/lustwish

/*
*	GUM
*/

/datum/loadout_item/pocket_items/gum_pack
	name = "一包口香糖"
	item_path = /obj/item/storage/box/gum

/datum/loadout_item/pocket_items/gum_pack_nicotine
	name = "一包尼古丁口香糖"
	item_path = /obj/item/storage/box/gum/nicotine

/datum/loadout_item/pocket_items/gum_pack_hp
	name = "一包 HP+ 口香糖"
	item_path = /obj/item/storage/box/gum/happiness

/*
*	LIPSTICK
*/

/datum/loadout_item/pocket_items/lipstick_black
	name = "口红（黑色）"
	item_path = /obj/item/lipstick/black

/datum/loadout_item/pocket_items/lipstick_jade
	name = "口红（玉色）"
	item_path = /obj/item/lipstick/jade

/datum/loadout_item/pocket_items/lipstick_purple
	name = "口红（紫色）"
	item_path = /obj/item/lipstick/purple

/*
*	MISC
*/

/datum/loadout_item/pocket_items/rag
	name = "抹布"
	item_path = /obj/item/rag

/datum/loadout_item/pocket_items/razor
	name = "剃刀"
	item_path = /obj/item/razor

/datum/loadout_item/pocket_items/matches
	name = "火柴盒"
	item_path = /obj/item/storage/box/matches

/datum/loadout_item/pocket_items/cheaplighter
	name = "廉价打火机"
	item_path = /obj/item/lighter/greyscale

/datum/loadout_item/pocket_items/ttsdevice
	name = "文字转语音装置"
	item_path = /obj/item/ttsdevice

/datum/loadout_item/pocket_items/paicard
	name = "个人 AI 设备"
	item_path = /obj/item/pai_card

/datum/loadout_item/pocket_items/link_scryer
	name = "MOD 链路窥视器"
	item_path = /obj/item/clothing/neck/link_scryer/loaded

/datum/loadout_item/pocket_items/cigarettes
	name = "香烟盒"
	item_path = /obj/item/storage/fancy/cigarettes

/datum/loadout_item/pocket_items/cigar //smoking is bad mkay
	name = "雪茄"
	item_path = /obj/item/cigarette/cigar

/datum/loadout_item/pocket_items/flask
	name = "便携酒壶"
	item_path = /obj/item/reagent_containers/cup/glass/flask

/datum/loadout_item/pocket_items/multipen
	name = "多色笔"
	item_path = /obj/item/pen/fourcolor

/datum/loadout_item/pocket_items/fountainpen
	name = "精致钢笔"
	item_path = /obj/item/pen/fountain

/datum/loadout_item/pocket_items/modular_laptop
	name = "模块化笔记本电脑"
	item_path = /obj/item/modular_computer/laptop/preset/civilian/closed

/datum/loadout_item/pocket_items/ringbox_gold
	name = "金戒指盒"
	item_path = /obj/item/storage/fancy/ringbox

/datum/loadout_item/pocket_items/ringbox_silver
	name = "银戒指盒"
	item_path = /obj/item/storage/fancy/ringbox/silver

/datum/loadout_item/pocket_items/ringbox_diamond
	name = "钻石戒指盒"
	item_path = /obj/item/storage/fancy/ringbox/diamond

/datum/loadout_item/pocket_items/tapeplayer
	name = "通用录音机"
	item_path = /obj/item/taperecorder

/datum/loadout_item/pocket_items/tape
	name = "备用盒式磁带"
	item_path = /obj/item/tape/random

/datum/loadout_item/pocket_items/newspaper
	name = "报纸"
	item_path = /obj/item/newspaper

/datum/loadout_item/pocket_items/hhmirror
	name = "手持镜子"
	item_path = /obj/item/hhmirror

/datum/loadout_item/pocket_items/cross
	name = "华丽十字架"
	item_path = /obj/item/crucifix

/datum/loadout_item/pocket_items/clipboard
	name = "写字板"
	item_path = /obj/item/clipboard

/datum/loadout_item/pocket_items/folder
	name = "文件夹"
	item_path = /obj/item/folder

/*
*	UTILITY
*/

/datum/loadout_item/pocket_items/moth_mre
	name = "蛾族口粮包"
	item_path = /obj/item/storage/box/mothic_rations

/datum/loadout_item/pocket_items/PSC_mre
	name = "泛斯拉夫联邦殖民口粮包"
	item_path = /obj/item/storage/box/colonial_rations

/datum/loadout_item/pocket_items/boot_mre
	name = "军用口粮包"
	item_path = /obj/item/storage/box/hecu_rations

/datum/loadout_item/pocket_items/colonial_thermocup
	name = "空殖民地保温杯"
	item_path = /obj/item/reagent_containers/cup/glass/coffee/colonial/empty

/datum/loadout_item/pocket_items/cloth_ten
	name = "十张布料"
	item_path = /obj/item/stack/sheet/cloth/ten

/datum/loadout_item/pocket_items/random_pizza
	name = "随机披萨盒"
	item_path = /obj/item/pizzabox/random

/datum/loadout_item/pocket_items/deforest_frontiermedkit
	name = "空边疆医疗包"
	item_path = /obj/item/storage/medkit/frontier

/datum/loadout_item/pocket_items/ingredients
	name = "随机食材盒"
	item_path = /obj/item/storage/box/ingredients/wildcard

/datum/loadout_item/pocket_items/six_beer
	name = "六罐装啤酒"
	item_path = /obj/item/storage/cans/sixbeer

/datum/loadout_item/pocket_items/six_soda
	name = "六罐装汽水"
	item_path = /obj/item/storage/cans/sixsoda

/datum/loadout_item/pocket_items/soap
	name = "一块肥皂"
	item_path = /obj/item/soap

/datum/loadout_item/pocket_items/mini_extinguisher
	name = "迷你灭火器"
	item_path = /obj/item/extinguisher/mini

/datum/loadout_item/pocket_items/binoculars
	name = "双筒望远镜"
	item_path = /obj/item/binoculars

/datum/loadout_item/pocket_items/drugs_happy
	name = "快乐药丸"
	item_path = /obj/item/storage/pill_bottle/happy

/datum/loadout_item/pocket_items/drugs_lsd
	name = "心智破坏药丸"
	item_path = /obj/item/storage/pill_bottle/lsd

/datum/loadout_item/pocket_items/drugs_weed
	name = "大麻种子"
	item_path = /obj/item/seeds/cannabis

/datum/loadout_item/pocket_items/drugs_reishi
	name = "灵芝种子"
	item_path = /obj/item/seeds/reishi

/datum/loadout_item/pocket_items/drugs_liberty
	name = "自由帽孢子"
	item_path = /obj/item/seeds/liberty

/datum/loadout_item/pocket_items/hand_labeler
	name = "手动贴标器"
	item_path = /obj/item/hand_labeler

/*
*	DONATOR
*/

/datum/loadout_item/pocket_items/donator
	donator_only = TRUE

/datum/loadout_item/pocket_items/donator/coin
	name = "铁币"
	item_path = /obj/item/coin/iron

/datum/loadout_item/pocket_items/donator/havana_cigar_case
	name = "哈瓦那雪茄"
	item_path = /obj/item/storage/fancy/cigarettes/cigars/havana

/datum/loadout_item/pocket_items/donator/vape
	name = "电子烟"
	item_path = /obj/item/vape
