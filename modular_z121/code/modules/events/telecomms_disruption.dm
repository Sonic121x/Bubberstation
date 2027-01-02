#define DISRUPTION_NETWORK "tcommsat"
#define DISRUPTION_WORD_PAIRS 26

/datum/round_event_control/telecomms_disruption
	name = "电信紊乱"
	description = "覆盖空间站主网的电信流量控制台代码，在全频道随机替换词语。需要手动修复，重复触发会重新覆盖。"
	typepath = /datum/round_event/telecomms_disruption
	category = EVENT_CATEGORY_ENGINEERING
	track = EVENT_TRACK_MODERATE
	tags = list(TAG_COMMUNAL)
	weight = 10
	min_players = 8
	earliest_start = 20 MINUTES
	max_occurrences = INFINITY

/datum/round_event_control/telecomms_disruption/can_spawn_event(players_amt, allow_magic = FALSE)
	if(!..() || STATION_TIME_PASSED() < earliest_start)
		return FALSE
	return find_targets(list(), list())

/// 只读取设备状态。所有目标服务器都应能从至少一台站内控制台手动修复。
/datum/round_event_control/telecomms_disruption/proc/find_targets(list/servers, list/consoles)
	var/has_online_server = FALSE
	for(var/obj/machinery/telecomms/server/server as anything in SSmachines.get_machines_by_type_and_subtypes(/obj/machinery/telecomms/server))
		if(server.network != DISRUPTION_NETWORK || !is_station_level(server.z) || !istype(get_area(server), /area/station))
			continue
		if(QDELETED(server.Compiler))
			return FALSE
		servers += server
		if(server.on)
			has_online_server = TRUE
	if(!has_online_server)
		return FALSE

	var/list/unreachable = servers.Copy()
	for(var/obj/machinery/computer/telecomms/traffic/console as anything in SSmachines.get_machines_by_type_and_subtypes(/obj/machinery/computer/telecomms/traffic))
		if(!console.is_operational || !is_station_level(console.z) || !istype(get_area(console), /area/station))
			continue
		// 仅地图预置的控制台可从未配置状态自动接入主网。
		if(console.network != DISRUPTION_NETWORK && !(console.unlimited_range && console.network == initial(console.network)))
			continue
		var/list/connected = servers.Copy()
		if(!console.unlimited_range)
			// 与电信流量控制台 refresh_servers() 的自建控制台扫描范围一致。
			for(var/obj/machinery/telecomms/server/server as anything in servers)
				if(get_dist(console, server) > 15)
					connected -= server
		if(!length(connected))
			continue
		consoles[console] = connected
		unreachable -= connected
	return !length(unreachable)

/datum/round_event/telecomms_disruption
	announce_chance = 50
	fakeable = FALSE

/datum/round_event/telecomms_disruption/start()
	var/datum/round_event_control/telecomms_disruption/event_control = control
	var/list/servers = list()
	var/list/consoles = list()
	// 排期后设备可能变化，管理员强制触发也会绕过自然事件的资格检查。
	if(!event_control?.find_targets(servers, consoles))
		announce_chance = 0
		message_admins("电信紊乱未生效，未找到可用的空间站主网服务器或可管理全部目标的控制台。")
		return

	var/script = generate_script()
	if(!deploy_script(servers, script))
		announce_chance = 0
		message_admins("电信紊乱的脚本编译失败，原有电信配置已保留。")
		return

	for(var/obj/machinery/computer/telecomms/traffic/console as anything in consoles)
		console.network = DISRUPTION_NETWORK
		console.servers = consoles[console]
		console.storedcode = script
		console.compiler_output = list("编译完成。")
		console.access_log += "\[[round_timestamp()]\] 系统异常：信号处理脚本已被覆盖。"
		SStgui.update_uis(console)
	log_telecomms("电信紊乱覆盖了 [length(servers)] 台主网服务器的脚本：\n[script]")
	for(var/mob/living/silicon/ai/ai as anything in GLOB.ai_list)
		to_chat(ai, span_warning("检测到电信主网信号处理异常，无线电消息的内容可能失真。请检查电信流量控制台。"))

/datum/round_event/telecomms_disruption/announce(fake)
	priority_announce("检测到空间站无线电信号异常。部分通讯内容可能失真，请通过其他方式核实重要消息。", "异常警报")

/// NTSL 按顺序替换子串。先处理复数，称呼和普通词均避开后续规则的查找词。
/datum/round_event/telecomms_disruption/proc/generate_script()
	var/list/replacements = list(
		"我们" = pick(
			"吾等", "咱们", "本门众人", "老夫一行", "吾辈", "臣等",
			"咱几个", "在下几人", "本派上下", "贫道一行", "咱这一伙", "本座一行",
		),
		"你们" = pick(
			"诸位", "尔等", "众卿", "各位大侠", "列位", "诸君",
			"各位道友", "众爱卿", "诸位客官", "诸位施主", "各路好汉", "诸位前辈",
		),
		"我" = pick(
			"洒家", "咱家", "朕", "在下", "鄙人", "吾", "本座", "老夫",
			"寡人", "本宫", "贫道", "老衲", "小生", "下官", "孤", "不才",
		),
		"你" = pick(
			"汝等", "阁下", "尔", "卿", "足下", "施主", "汝", "仁兄",
			"道友", "大人", "客官", "少侠", "爱卿", "小友", "尊驾", "前辈",
		),
	)
	// 分组仅便于维护，所有普通词在同一池中抽取，均可作为原词或替换结果。
	var/list/words = list(
		// 船员、访客与生物
		"舰长", "主管", "医生", "护士", "厨师", "酒保", "小丑", "默剧演员", "助手", "工程师",
		"科学家", "律师", "侦探", "牧师", "矿工", "清洁工", "机器人", "船员", "安保", "叛徒",
		"军需官", "典狱长", "大气技师", "化学家", "植物学家", "遗传学家", "病毒学家", "急救员", "人工智能", "无人机",
		"辛迪加", "变形怪", "吸血鬼", "异形", "海盗", "忍者", "史莱姆", "柯基", "鲤鱼", "猴子",
		"电信专家", "法医", "护工", "首席医疗官", "惩教官", "蓝盾", "馆长", "货运技术员", "比特潜行者", "调酒师",
		"助理", "囚犯", "访客", "病人", "嫌疑人", "目击者", "人质", "特工", "指挥官", "赛博",
		"纳米传讯", "中央指挥部", "巫师", "幽灵", "僵尸", "蜘蛛", "老鼠", "鹦鹉", "企鹅", "蜥蜴",
		// 部门与地点
		"医疗部", "工程部", "科研部", "货运部", "酒吧", "厨房", "走廊", "厕所", "舰桥", "监狱",
		"宿舍", "教堂", "军械库", "大厅", "仓库", "太空", "空间站", "穿梭机", "到达区", "逃生区",
		"维护区", "医务室", "手术室", "停尸房", "实验室", "图书馆", "办公室", "休息室", "餐厅", "花园",
		"机房", "引擎室", "矿站", "矿井", "前台", "门口", "路口", "电梯", "车站", "禁闭室",
		"电信控制室", "传送室", "全息甲板", "焚化室", "配电室", "金库", "审讯室", "法庭", "会议室", "机库",
		"大气部", "服务部", "药房", "化学室", "病房", "冷藏室", "温室", "游泳池", "淋浴室", "健身房",
		"北边", "南边", "东边", "西边", "楼上", "楼下", "入口", "出口", "拐角", "隔壁",
		// 食物、物品与物资
		"香蕉", "披萨", "蛋糕", "汉堡", "咖啡", "牛奶", "土豆", "肥皂", "扳手", "撬棍",
		"焊枪", "工具箱", "氧气", "血液", "炸弹", "奇点", "核弹", "气闸", "电台", "垃圾",
		"苹果", "面包", "奶酪", "甜甜圈", "冰淇淋", "啤酒", "可乐", "法棍", "烤肉", "辣椒",
		"螺丝刀", "绝缘手套", "灭火器", "手铐", "警棍", "能量枪", "除颤器", "急救箱", "针筒", "担架",
		"身份卡", "耳机", "背包", "手电筒", "电池", "电缆", "摄像头", "气罐", "储物柜", "拖把",
		"薯条", "三明治", "饺子", "煎蛋", "巧克力", "爆米花", "果汁", "奶茶", "伏特加", "圣水",
		"机甲", "防毒面具", "防暴盾", "闪光弹", "能量剑", "核认证磁盘", "防弹衣", "头盔", "磁力靴", "激光枪",
		"喇叭", "橡皮鸭", "毛绒玩具", "水桶", "椅子", "棺材", "轮椅", "板条箱", "烧杯", "钢板",
		// 设备与事故
		"超物质", "特斯拉", "等离子体", "氮气", "重力", "电力", "管道", "通风口", "无线电", "服务器",
		"救命", "死亡", "火灾", "爆炸", "袭击", "危险", "紧急", "受伤", "中毒", "失压",
		"崩解", "泄漏", "过载", "停电", "辐射", "起火", "警报", "入侵", "失踪", "昏迷",
		"反应堆", "发电机", "太阳能", "控制台", "通讯", "频道", "信号", "传感器", "监控", "门禁",
		"离子风暴", "电磁脉冲", "蓝空间异常", "生物危害", "陨石", "断电", "失控", "故障", "破损", "高温",
		"缺氧", "窒息", "失血", "骨折", "烧伤", "感染", "发烧", "疼痛", "心跳", "呼吸",
		"尸体", "伤员", "药物", "绷带", "手术台", "义肢", "大脑", "心脏", "抢救", "复活",
		// 无线电呼叫与日常对话
		"支援", "撤离", "求救", "治疗", "维修", "抓捕", "报告", "开门", "派对", "开饭",
		"跳舞", "求婚", "睡觉", "上班", "下班", "集合", "收到", "需要", "马上", "谢谢",
		"呼叫", "请求", "确认", "回答", "注意", "赶快", "撤退", "封锁", "检查", "调查",
		"有人", "哪里", "什么", "现在", "这里", "那边", "帮忙", "等等", "没事", "再见",
		"位置", "坐标", "方向", "情况", "目标", "消息", "命令", "权限", "密码", "证据",
		"发现", "看到", "听到", "找到", "失联", "联系", "回复", "重复", "通知", "广播",
		"过来", "回去", "跟上", "出来", "进去", "离开", "路过", "靠近", "躲开", "快跑",
		"关门", "放行", "拦住", "放下", "举手", "投降", "开火", "停火", "追捕", "越狱",
		"带上", "送到", "搬运", "申请", "购买", "签字", "批准", "拒绝", "交易", "发工资",
		"刚才", "已经", "正在", "准备", "立刻", "稍等", "安全", "正常", "完成", "取消",
		"早安", "抱歉", "请问", "可以", "不要", "真的", "开玩笑", "吃饭", "喝酒", "摸鱼",
	)
	for(var/index in 1 to DISRUPTION_WORD_PAIRS)
		var/source_word = pick_n_take(words)
		replacements[source_word] = pick_n_take(words)

	// 解释器会截断超过 1024 字节的字符串。先在局部变量中处理，过长时保留原信号。
	var/length_guard = "    if (length(msg) >= 1024) { return sig; }"
	var/list/lines = list("def process_signal(sig) {", "    msg = sig.content;", length_guard)
	for(var/source_word in replacements)
		var/replacement = replacements[source_word]
		lines += "    msg = replace(msg, \"[source_word]\", \"[replacement]\");"
		if(length(replacement) > length(source_word))
			lines += length_guard
	lines += "    sig.content = msg;"
	lines += "    return sig;"
	lines += "}"
	return jointext(lines, "\n")

/// 独立预编译每台服务器的解释器。所有脚本就绪前不改动正在使用的程序。
/datum/round_event/telecomms_disruption/proc/deploy_script(list/servers, script)
	var/datum/TCS_Compiler/staging = new
	var/list/programs = list()
	for(var/obj/machinery/telecomms/server/server as anything in servers)
		var/list/errors = staging.Compile(script)
		if(length(errors) || !staging.interpreter?.ProcExists("process_signal"))
			staging.garbage_collect()
			qdel(staging)
			return FALSE
		var/datum/n_Interpreter/TCS_Interpreter/program = staging.interpreter
		staging.interpreter = null
		program.Compiler = server.Compiler
		program.container = server.Compiler
		programs[server] = program
	qdel(staging)

	for(var/obj/machinery/telecomms/server/server as anything in servers)
		server.Compiler.interpreter = programs[server]
		server.compile_warnings = list()
		server.rawcode = script
		server.compiledcode = script
		server.autoruncode = TRUE
	return TRUE

#undef DISRUPTION_NETWORK
#undef DISRUPTION_WORD_PAIRS
