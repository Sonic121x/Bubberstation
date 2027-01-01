//New gun sprites and lore. Most of the lore is by me (IbexGoetia), while the sprites have all been made by Zydras.

/obj/item/gun/energy/laser
	name = "\improper 群星SC-1激光卡宾枪"
	desc = "一款基础型激光卡宾枪，发射可穿透玻璃和薄金属的聚焦光束。"
	icon = 'modular_zubbers/icons/obj/weapons/guns/energy.dmi'

/obj/item/gun/energy/laser/add_deep_lore()
	AddElement(/datum/element/examine_lore, \
		lore_hint = span_notice("你可以[EXAMINE_HINT("仔细查看")]，进一步了解[src]。"), \
		lore = "群星激光公司的“星战”1 型（SC-1）是一款利用专利等离子透镜发射聚焦激光束的能量枪。\
		顾名思义，这款枪最初是为太空作战设计的，发射的光束可以穿过舷窗和其他半透明屏障。\
		<br>\
		凭借简单的设计和低廉的造价，它逐渐成了纳米传讯等众多组织的安保力量和军队的主力武器，\
		也是银河系中知名度最高、使用最广泛的枪械之一。<br>\
		<br>\
		它独特的轮廓早已深入人心，经常和其他标志性武器一起\
		出现在电子游戏和动作电影中。<br>\
		<br>\
		尽管 SC-1 问世已久，市面上也有了 2 型等更新的型号，\
		它依然凭借出色的可靠性广受青睐。<br>\
		<br>\
		不过，便宜好用也有代价。这款枪有着同时代许多能量武器的通病。\
		一旦给内置电源加装电磁脉冲屏蔽层，热量就很难传到散热片上。\
		为了避免长时间使用后烫熟射手的双手，甚至直接在射手面前炸开，工程师们只好在防护上做些让步。" \
	)

/obj/item/gun/energy/laser/carbine
	name = "\improper 群星SC-1A自动激光卡宾枪"
	desc = "一款基础型自动激光卡宾枪，快速发射威力较弱、可穿透玻璃和薄金属的聚焦光束。"

/obj/item/gun/energy/laser/carbine/add_deep_lore()
	AddElement(/datum/element/examine_lore, \
		lore_hint = span_notice("你可以[EXAMINE_HINT("仔细查看")]，进一步了解[src]。"), \
		lore = "群星激光公司的“星战”1A 型是 SC-1 的自动型，同样利用专利等离子透镜发射聚焦激光束。\
		它牺牲了单发威力，换来射速高得多的自动射击模式，更适合火力压制和近距离交战。<br>\
		<br>\
		和原型一样，这款枪也有同时代许多能量武器的通病。\
		一旦给电源加装电磁脉冲屏蔽层，热量就很难传到散热片上。\
		SC-1A 的高射速使这个问题更加棘手。研究人员花了好几个月才找到一套效率足够高的温控系统，\
		能让射手一口气打光整块电池的电量，双手也不至于被严重烫伤。"\
	)

/obj/item/gun/energy/laser/retro
	name = "\improper 群星LR-1能量枪"
	desc = "这件老古董是群星激光公司进军能量武器领域的首作，早已淘汰，性能和安全性都远不及后续型号。尽管如此，它依然杀伤力十足，维护起来也很简单，深受海盗和其他亡命之徒的喜爱。"

/obj/item/gun/energy/laser/retro/old/give_manufacturer_examine()
	AddElement(/datum/element/manufacturer_examine, COMPANY_REMOVED)

/obj/item/gun/energy/laser/retro/add_deep_lore()
	AddElement(/datum/element/examine_lore, \
		lore_hint = span_notice("你可以[EXAMINE_HINT("仔细查看")]，进一步了解[src]。"), \
		lore = "群星激光公司的 LR 1 型是最早投入实战的单兵激光武器之一。这把沉甸甸的原型枪来自一个早已远去的时代。\
		一枚硕大的透镜、一块只比砖头略小的电池，再加上一套简陋的冷却系统，就凑成了这件颇有韵味的老古董。<br>\
		<br>\
		LR-1 很快就被后继型号取代，倒也不难理解。至于群星激光公司是怎么处理这批旧枪的，坊间流传着不少传奇故事。\
		有人说他们找了条沟把枪全埋了，也有人说他们干脆把枪全扔进了太空。\
		总之，大批余货辗转流入了市场，有些是当废品卖掉的，有些则是从残骸和废弃飞船中捡回来的。<br>\
		<br>\
		如今，用 LR-1 的大多是海盗、走私犯和买不起新枪的穷帮派。\
		偶尔也会有一把保存完好的稀罕货现身，引得古董收藏家和倒爷们争相抢购，成交价往往高得离谱。" \
	)

/obj/item/gun/energy/laser/hellgun
	name = "\improper “地狱火”能量步枪"
	desc = "黑市改装的 SC-1，牺牲能效和安全性来换取极致的威力，命中后会造成极其严重的烧伤。"
	icon = 'modular_zubbers/icons/obj/weapons/guns/energy.dmi'

/obj/item/gun/energy/laser/hellgun/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/reskinable_item, /datum/atom_skin/hellgun)

/datum/atom_skin/hellgun
	abstract_type = /datum/atom_skin/hellgun

/datum/atom_skin/hellgun/allstar
	preview_name = "Allstar"
	new_icon_state = "hellgun"

/datum/atom_skin/hellgun/nanotrasen
	preview_name = "Nanotrasen"
	new_icon_state = "bshg"

/datum/atom_skin/hellgun/legacy
	preview_name = "Legacy"
	new_icon_state = "hellgun_legacy"

/obj/item/gun/energy/laser/hellfire/add_deep_lore()
	AddElement(/datum/element/examine_lore, \
		lore_hint = span_notice("你可以[EXAMINE_HINT("仔细查看")]，进一步了解[src]。"), \
		lore = "“地狱火”是黑市上非法改装的 SC-1。改装者重新调校了电池，牺牲能效来提高每一发的能量输出，\
		还绕过了多道保险，甚至干脆把安全装置拆下来当备件。\
		这样打出的激光束能造成极其严重的烧伤，“地狱火”也因此得名。无论是被枪口对准的人，还是握枪的人，面临的危险都大得多了。<br>\
		<br>\
		虽然大多数星区都把“地狱火”列为违禁品，但各行各业都有人使用它，\
		尤其是在顺旋星区和 C7 星区这样的偏远地带，\
		从海盗、走私犯、雇佣兵到民兵、FTU 成员和殖民者，谁手里都可能有一把。<br>\
		<br>\
		“地狱火”大多是后巷里的地下作坊用偷来的或二手的 SC-1 拼装而成的，找不出两把一模一样的。\
		改装加重了原枪的散热问题，“地狱火”用起来格外烫手，持续开火的时间越长，出故障的可能性就越大。<br>\
		<br>\
		不用说，保修肯定是没了。"\
	)

/obj/item/gun/energy/ionrifle
	icon = 'modular_zubbers/icons/obj/weapons/guns/energy.dmi'

/obj/item/gun/energy/ionrifle/carbine
	icon = 'modular_zubbers/icons/obj/weapons/guns/energy.dmi'

/obj/item/gun/energy/e_gun
	name = "\improper 群星SC-2能量卡宾枪"
	desc = "一款基础型混合能量卡宾枪，具备失能和杀伤两种模式。"
	icon = 'modular_zubbers/icons/obj/weapons/guns/energy.dmi'
	shaded_charge = SHADED_CHARGE_MODE_LABELED

/obj/item/gun/energy/e_gun/mini/practice_phaser
	shaded_charge = FALSE

/obj/item/gun/energy/laser/xray
	name = "\improper 群星SC-XR原型X射线步枪"
	desc = "一款尚处于早期实验阶段的能量步枪，发射的聚焦 X 射线束能穿过大多数墙壁和物体表面。严格来说，这把原型枪仍是群星激光公司的机密。"
	icon = 'modular_zubbers/icons/obj/weapons/guns/energy.dmi'
	shaded_charge = SHADED_CHARGE_MODE_LABELED

/obj/item/gun/energy/laser/xray/add_deep_lore()
	AddElement(/datum/element/examine_lore, \
		lore_hint = span_notice("你可以[EXAMINE_HINT("仔细查看")]，进一步了解[src]。"), \
		lore = "群星 SC-XR 原型枪在设计文件中的代号是“骷髅钥匙”，由“星战”系列枪械大幅改造而来。\
		聚焦的射线穿过一组人造晶体透镜，以高强度 X 射线的形式射出。\
		这束射线可以穿过大多数墙壁和物体表面，直到碰上有机物才会释放能量。<br>\
		<br>\
		按规定，这款原型枪的设计属于群星激光公司的机密，究竟是怎么泄露的，至今无人知晓。\
		无论如何，图纸已经流入民间，这款枪也开始在银河系各地现身。<br>\
		<br>\
		长期待在这种武器附近很可能有害健康，不过还没人做过相关研究。\
		群星激光公司当然立刻声明，这份设计是未经授权外泄的，因此长期使用 SC-XR 造成的任何损害，公司概不负责。"\
	)

/obj/item/gun/energy/e_gun/stun
	shaded_charge = FALSE

/obj/item/gun/energy/e_gun/old
	shaded_charge = FALSE

/obj/item/gun/energy/e_gun/dragnet
	shaded_charge = FALSE

/obj/item/gun/energy/e_gun/turret
	shaded_charge = FALSE

/obj/item/gun/energy/e_gun/advtaser/mounted
	shaded_charge = FALSE

/obj/item/gun/energy/laser
	icon = 'modular_zubbers/icons/obj/weapons/guns/energy.dmi'

/obj/item/gun/energy/laser/retro/old/give_manufacturer_examine()
	AddElement(/datum/element/manufacturer_examine, COMPANY_ALLSTAR_NT)

/obj/item/gun/energy/laser/captain/add_deep_lore()
	AddElement(/datum/element/examine_lore, \
		lore_hint = span_notice("你可以[EXAMINE_HINT("仔细查看")]，进一步了解[src]。"), \
		lore = "群星激光公司和纳米传讯曾短暂合作，为少数客户定制了一批 SC-1 激光枪。这些客户大多是富有的星舰舰长、政客和军方将领，想在平民面前显摆一番。\
		其中的 SC-1-HE“地狱火版”采用改良透镜，每一发都威力惊人，内置的微型聚变电池还能在射击间隙自行充电。<br>\
		<br>\
		这个系列最终一败涂地。事实证明，使用这款武器还真就构成了战争罪。\
		立法机构不得不为它专门制定好几条法律法规。丑闻闹得太大，整个项目只得搁置。<br>\
		<br>\
		如今，地球政府辖区内已全面禁止这种枪，一经查获便会迅速报废。\
		这也是纳米传讯坚持要求高级军官将手中的这款枪锁好保管的主要原因。\
		所有设计图纸及相关记录都被没收销毁。\
		两名设计师中，一人被关进了戒备最森严的疗养院，另一人则不幸被人扔出了窗外。调查很快就认定他是畏罪自杀。<br>\
		<br>\
		不过，黑市上的枪械改装师最终还是靠着几经转述、早已走样的传闻仿制出了这种武器。\
		如今在社会底层和落后星区流通的“地狱火”，就是这样一批粗制滥造、靠不住的仿品。<br>\
		<br>\
		辛迪加倒是对亲手研究早期原型枪格外感兴趣。\
		一名称职的舰长理应时刻确保这把枪万无一失……也许吧。"\
	)

/obj/item/gun/energy/laser/soul
	name = "\improper 群星LR-2能量枪"
	desc = "这件老古董和 SC-1 沾亲带故，差点成了群星激光公司的绝唱。这个宝贝险些让公司破产，如今却成了精美的收藏品。比起前代 LR-1，它还真能派上用场。"

/obj/item/gun/energy/laser/soul/add_deep_lore()
	AddElement(/datum/element/examine_lore, \
		lore_hint = span_notice("你可以[EXAMINE_HINT("仔细查看")]，进一步了解[src]。"), \
		lore = "群星激光公司的 LR 2 型是 LR 系列的最后一款步枪，也险些成了整家公司的绝唱。\
		这把枪性能出色，比笨重的 LR-1 进步了不少。它有更精密的等离子透镜、更好的冷却系统，电池虽然还和砖头一样重，个头总算没砖头那么大了。\
		可惜，它的造价也高到了足以让公司破产的地步。<br>\
		<br>\
		LR-2 的每个零件都得精雕细琢才能正常工作，生产成本也因此水涨船高。\
		群星激光公司几乎是在赌，赌投资人愿意掏钱，赌客户愿意买单。\
		遗憾的是，两头都赌输了。<br>\
		<br>\
		救了公司的，恰恰是他们从 LR-2 身上吸取的教训。\
		工程师们弄清楚了哪些设计可以简化，哪些零件可以拿掉来降低成本。\
		LR 系列最终以失败告终，由 SC 系列接棒。正是 LR 蹒跚迈出的那几步，才有了 SC 后来的健步如飞。<br>\
		<br>\
		存世的 LR-2 稀少珍贵，用起来也比 LR-1 顺手得多。\
		自从群星激光公司停产这款枪，价格就一路上涨，收藏家和老兵却依然四处寻觅。"\
	)

/obj/item/gun/energy/laser/pistol
	name = "\improper 群星SC-1P激光手枪"
	desc = "这件老古董和 SC-1 沾亲带故，差点成了群星激光公司的绝唱。这个宝贝险些让公司破产，如今却成了精美的收藏品。比起前代 LR-1，它还真能派上用场。"

/obj/item/gun/energy/laser/pistol/add_deep_lore()
	AddElement(/datum/element/examine_lore, \
		lore_hint = span_notice("你可以[EXAMINE_HINT("仔细查看")]，进一步了解[src]。"), \
		lore = "群星激光公司的“星战”1P 型是一款以大哥 SC-1 为蓝本的紧凑型手枪，牺牲了射程和威力，换来了小巧的身形。\
		安保官、船员，\
		还有任何想在口袋里揣把激光枪的人，都很喜欢拿它当备用武器。<br>\
		<br>\
		直到今天，依然没有哪款枪能取代 SC-1P。\
		就连那些终于下决心把旧 1 型换成 2 型的人，多半也还随身带着一把 1P 型。\
		主要原因很简单，想保留 2 型的性能，又把枪做得足够小，实在是太贵了。<br>\
		<br>\
		它也有群星激光公司旗下所有能量武器的老毛病。\
		要充分防护电磁脉冲就难免影响散热片的工作，而这把枪的体积小得多，问题也就更严重了。"\
	)

/obj/item/gun/energy/disabler
	icon = 'modular_zubbers/icons/obj/weapons/guns/energy.dmi'
	shaded_charge = TRUE

/obj/item/gun/energy/disabler/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/reskinable_item, /datum/atom_skin/disabler)

/datum/atom_skin/disabler
	abstract_type = /datum/atom_skin/disabler

/datum/atom_skin/disabler/allstar
	preview_name = "Allstar"
	new_icon_state = "disabler"

/datum/atom_skin/disabler/legacy
	preview_name = "Legacy"
	new_icon_state = "disabler_legacy"

/obj/item/gun/energy/disabler/smg/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/reskinable_item, /datum/atom_skin/disabler_smg)

/datum/atom_skin/disabler_smg
	abstract_type = /datum/atom_skin/disabler_smg

/datum/atom_skin/disabler_smg/allstar
	preview_name = "Allstar"
	new_icon_state = "disabler_smg"

/datum/atom_skin/disabler_smg/legacy
	preview_name = "Legacy"
	new_icon_state = "disabler_smg_legacy"

/obj/item/gun/energy/e_gun/nuclear
	icon = 'modular_zubbers/icons/obj/weapons/guns/energy.dmi'
	ammo_x_offset = 2
	shaded_charge = FALSE

/obj/item/gun/energy/e_gun/nuclear_smg
	icon = 'modular_zubbers/icons/obj/weapons/guns/energy.dmi'
	ammo_x_offset = 2
	shaded_charge = FALSE
