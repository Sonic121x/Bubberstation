//Title Capitalization for names please!!!

/datum/loadout_item/accessory/armband
	abstract_type = /datum/loadout_item/accessory/armband
	group = "臂章"

/datum/loadout_item/accessory/armband/med/blue
	name = "蓝白臂章"
	item_path = /obj/item/clothing/accessory/armband/medblue/nonsec

/datum/loadout_item/accessory/armband/med
	name = "白色臂章"
	item_path = /obj/item/clothing/accessory/armband/med/nonsec

/datum/loadout_item/accessory/armband/cargo
	name = "棕色臂章"
	item_path = /obj/item/clothing/accessory/armband/cargo/nonsec

/datum/loadout_item/accessory/armband/engineering
	name = "橙色臂章"
	item_path = /obj/item/clothing/accessory/armband/engine/nonsec

/datum/loadout_item/accessory/armband/red
	name = "红色臂章"
	item_path = /obj/item/clothing/accessory/armband

/datum/loadout_item/accessory/armband/science
	name = "紫色臂章"
	item_path = /obj/item/clothing/accessory/armband/science/nonsec

/datum/loadout_item/accessory/lewdapron
	name = "乳胶女仆围裙"
	item_path = /obj/item/clothing/accessory/lewdapron

/datum/loadout_item/accessory/lone_skirt
	name = "可调色夹扣式半身裙"
	item_path = /obj/item/clothing/accessory/lone_skirt

/datum/loadout_item/accessory/miniskirt
	name = "可调色夹扣式迷你裙"
	item_path = /obj/item/clothing/accessory/miniskirt

//No red armband for obvious reasons.

/*
*	MISC
*/

/datum/loadout_item/accessory/heirloom
	abstract_type = /datum/loadout_item/accessory/heirloom
	group = "传家宝与徽章"

/datum/loadout_item/accessory/heirloom/bone_charm
	name = "传家骨护符"
	item_path = /obj/item/clothing/accessory/talisman/armourless

/datum/loadout_item/accessory/heirloom/bone_codpiece
	name = "传家骷髅护裆"
	item_path = /obj/item/clothing/accessory/skullcodpiece/armourless

/datum/loadout_item/accessory/heirloom/sinew_kilt
	name = "传家肌腱短裙"
	item_path = /obj/item/clothing/accessory/skilt/armourless

/datum/loadout_item/accessory/heirloom/holobadge
	name = "全息徽章"
	item_path = /obj/item/clothing/accessory/badge/holo

/datum/loadout_item/accessory/heirloom/holobadge/cord
	name = "全息徽章（挂绳）"
	item_path = /obj/item/clothing/accessory/badge/holo/cord

/datum/loadout_item/accessory/heirloom/dogtags
	name = "狗牌"
	item_path = /obj/item/clothing/accessory/dogtags

/datum/loadout_item/accessory/heirloom/mercbadge
	name = "翡翠徽章"
	item_path = /obj/item/clothing/accessory/badge/holo/jade
	//ckeywhitelist = list("konstyantyn")

/datum/loadout_item/accessory/heirloom/syntech
	name = "标准化安全别针"
	item_path = /obj/item/clothing/accessory/syntech
/*
*
* Accessory Medals
*
*/
/datum/loadout_item/accessory/medal
	abstract_type = /datum/loadout_item/accessory/medal
	group = "勋章"

/datum/loadout_item/accessory/medal/fake_medal
	name = "假勋章"
	item_path = /obj/item/clothing/accessory/fake/medal

/datum/loadout_item/accessory/medal/shield
	name = "勋章·盾形"
	item_path = /obj/item/clothing/accessory/bubber/acc_medal/shield

/datum/loadout_item/accessory/medal/shield_br
	name = "勋章·盾形（横杠缎带）"
	item_path = /obj/item/clothing/accessory/bubber/acc_medal/shield/bar_ribbon

/datum/loadout_item/accessory/medal/shield_h
	name = "勋章·盾形（空心）"
	item_path = /obj/item/clothing/accessory/bubber/acc_medal/shield/hollow

/datum/loadout_item/accessory/medal/bar
	name = "勋章·横杠"
	item_path = /obj/item/clothing/accessory/bubber/acc_medal/bar

/datum/loadout_item/accessory/medal/bar_br
	name = "勋章·横杠（横杠缎带）"
	item_path = /obj/item/clothing/accessory/bubber/acc_medal/bar/bar_ribbon

/datum/loadout_item/accessory/medal/bar_h
	name = "勋章·横杠（空心）"
	item_path = /obj/item/clothing/accessory/bubber/acc_medal/bar/hollow

/datum/loadout_item/accessory/medal/circle
	name = "勋章·圆形"
	item_path = /obj/item/clothing/accessory/bubber/acc_medal/circle

/datum/loadout_item/accessory/medal/circle_br
	name = "勋章·圆形（横杠缎带）"
	item_path = /obj/item/clothing/accessory/bubber/acc_medal/circle/bar_ribbon

/datum/loadout_item/accessory/medal/circle_alt
	name = "勋章·圆形（备选）"
	item_path = /obj/item/clothing/accessory/bubber/acc_medal
	//This is actually the default setup for our medals!

/datum/loadout_item/accessory/medal/circle_h
	name = "勋章·圆形（空心）"
	item_path = /obj/item/clothing/accessory/bubber/acc_medal/circle/hollow

/datum/loadout_item/accessory/medal/circle_h_br
	name = "勋章·圆形（空心，横杠缎带）"
	item_path = /obj/item/clothing/accessory/bubber/acc_medal/circle/hollow/bar_ribbon

/datum/loadout_item/accessory/medal/heart
	name = "勋章·心形"
	item_path = /obj/item/clothing/accessory/bubber/acc_medal/heart

/datum/loadout_item/accessory/medal/heart_br
	name = "勋章·心形（横杠缎带）"
	item_path = /obj/item/clothing/accessory/bubber/acc_medal/heart/bar_ribbon

/datum/loadout_item/accessory/medal/heart_s
	name = "勋章·心形（特殊）"
	item_path = /obj/item/clothing/accessory/bubber/acc_medal/heart/special

/datum/loadout_item/accessory/medal/heart_s_br
	name = "勋章·心形（特殊，横杠缎带）"
	item_path = /obj/item/clothing/accessory/bubber/acc_medal/heart/special/bar_ribbon

/datum/loadout_item/accessory/medal/crown
	name = "勋章·皇冠"
	item_path = /obj/item/clothing/accessory/bubber/acc_medal/crown

/datum/loadout_item/accessory/medal/crown_br
	name = "勋章·皇冠（横杠缎带）"
	item_path = /obj/item/clothing/accessory/bubber/acc_medal/crown/bar_ribbon

/datum/loadout_item/accessory/medal/crown_h
	name = "勋章·皇冠（空心）"
	item_path = /obj/item/clothing/accessory/bubber/acc_medal/crown/hollow

/datum/loadout_item/accessory/medal/crown_h_br
	name = "勋章·皇冠（空心，横杠缎带）"
	item_path = /obj/item/clothing/accessory/bubber/acc_medal/crown/hollow/bar_ribbon

/datum/loadout_item/accessory/medal/rankpin_star
	name = "军衔别针（星形）"
	item_path = /obj/item/clothing/accessory/bubber/acc_medal/rankpin

/datum/loadout_item/accessory/medal/rankpin_bar
	name = "军衔别针（横杠）"
	item_path = /obj/item/clothing/accessory/bubber/acc_medal/rankpin/bar

/datum/loadout_item/accessory/medal/rankpin_twobar
	name = "军衔别针（双横杠）"
	item_path = /obj/item/clothing/accessory/bubber/acc_medal/rankpin/two_bar

/datum/loadout_item/accessory/medal/kiara
	name = "斯蒂尔徽章"
	item_path = /obj/item/clothing/accessory/medal/steele
	//ckeywhitelist = list("inferno707")

/*
* Special Pins
*/

/datum/loadout_item/accessory/medal/cc_pin
	name = "领针·中央指挥部"
	item_path = /obj/item/clothing/accessory/bubber/acc_medal/neckpin/centcom
	restricted_roles = list(JOB_NT_REP, JOB_CAPTAIN, JOB_BLUESHIELD)

/datum/loadout_item/accessory/medal/nt_pin
	name = "领针·纳米传讯"
	item_path = /obj/item/clothing/accessory/bubber/acc_medal/neckpin

/datum/loadout_item/accessory/medal/pt_pin
	name = "领针·塔肯港"
	item_path = /obj/item/clothing/accessory/bubber/acc_medal/neckpin/porttarkon

