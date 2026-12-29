# TGUI 中文名称搜索

玩家和管理员可以在原有搜索框里混用汉字、全拼和首字母。例如，在自动车床中输入 `luosidao`、`lsd`、`螺sd` 或 `Luo Si Da`，都能找到“螺丝刀”。可从任意一个汉字开始连续输入，最后一个音节可以只输入开头。`ld` 不能跳过“丝”。

拼音分支忽略大小写和半角空格，`ü` 与 `v` 等价。数字、标点和原有的英文片段仍要按顺序匹配。原文搜索、每个界面的起搜长度、排序和可见范围继续生效。

## 接入方式

- [TGUI 匹配器](index.ts) 通过 `tgui/pinyin` 别名提供给界面。两份 JSON 随 TGUI 脚本打包。首次需要拼音时展开字表，每个窗口最多保留 16,384 个名称索引。大型管理员目录分批准备，每批最多 128 项。
- 单个名称用 `matchesName(label, query)`。已有原文判断时，用 `matchesPinyin(label, query)` 补充匹配。调用 `createNameSearch` 时，第二个参数保留原有搜索文本。若其中包含说明、账号、路径或多个字段，第三个参数必须单独返回可搜名称或名称数组。
- [模糊搜索](useFuzzyNameSearch.ts) 保留原文结果，再按原条目补入名称匹配。[可搜索下拉框](NameSearchDropdown.tsx) 选中后仍提交原名称。不要把中文显示名或拼音写回业务字段。
- [DM 匹配器](search.dm) 在遍历前调用一次 `z121_pinyin_query(query)`，对原文未命中的候选名调用 `z121_pinyin_find(label, needle)`。返回从 1 开始的字节位置，未命中返回 0。两组动态缓存各保存至多 2,048 个名称。

[MOD 清单](../include.dm) 加载服务端匹配器和图书馆查询。[Rspack](../../tgui/rspack.config.ts) 和 [TypeScript](../../tgui/tsconfig.json) 将 `tgui/pinyin` 指向本目录。[构建脚本](../../tools/build/build.ts) 跟踪模块和词库变更，两份 JSON 的更新会触发 TGUI 打包和 DM 编译。

## 搜索入口覆盖表

下表按筛选位置列出实现。文件名相对于 [TGUI 界面目录](../../tgui/packages/tgui/interfaces)。多处使用同一组件的界面共用该组件的行为。

| 界面或组件 | 支持拼音的字段 | 保持原有行为 |
| --- | --- | --- |
| ListInputWindow、CheckboxInput | 选项显示名 | 单选隐藏搜索框时按首字母跳转，复选保留原编号与选择上限 |
| PersonalCrafting、StackCrafting、Fabrication/DesignBrowser | 配方、材料、已有可搜分类及设计名称 | 可制作条件、配方引用和数量 |
| Cargo、Vending、SmartVend、Uplink、ProduceConsole、SeedTable、FishAnalyzer | 补给包、商品、种子和鱼类名称 | 说明原文、库存、货运 25 条上限 |
| Techweb、IntegratedCircuit、ChemDispenser、Photocopier | 科技、解锁设计、电路元件、反应和表单名称 | 原设计、固定项、技术解锁条件 |
| OreContainer、OreRedemptionMachine、OreSilo | 矿物、材料、人员、职务、机器、区域和物品名称 | 数量和日志动作不按拼音扩展 |
| OperatingComputer、common/AtmosHandbook | 手术、工具、气体及反应名称 | 原模糊排序或界面排序，手册失焦时定位详情 |
| CameraConsole、BluespaceLocator、Gps、TelecommsMonitor | 摄像头、目标、信标及电信设备的中文显示名 | 原 ID、设备引用、信号标签 |
| CrewConsole、CrewConsoleBubbers、CrewConsoleBubbersSec、ZubbersCharacterDirectory | 人名及监控中的“未知” | 原身份与定位目标 |
| MedicalRecords、SecurityRecords、NtosRecords、NtosMessenger | 各自原本可搜的姓名、职务和种族名 | 指纹、DNA、状态及正文原文搜索 |
| NtosEmojipedia、NtosNetDownloader、AiCoreDisplayPicker、AiStatusDisplayPicker | 表情、程序、外观与图案名称 | 表情键、程序标识及图标状态 |
| PreferencesMenu、NetpodOutfits、SelectEquipment | 外观、性格、特性、装备、设置、快捷键和职业显示名 | 说明与提示原文，装备路径及存档键不变 |
| EmotePanel、InteractionPanel、CellularEmporium、Spellbook | 动作、互动、栏位、物品、能力、法术及可搜法术分类 | 原命令、说明及免法袍筛选 |
| AutomatedAnnouncement、BotAnnouncement、RequestManager、LogViewer | 公告配置、行名、快捷按钮、请求人及日志分类 | 正文、变量、日志内容和正则 |
| Orbit、AdminVerbPanel、ControllerOverview、DynamicAdmin、ForceEvent、Policypanel | 角色、职业、管理指令、目标、子系统、规则集、事件和规则名称 | 账号、快捷操作和原指令，规则优先匹配原文 |
| SpawnSearch、SpawnPanel、LootPanel | 名称模式下的物品、生物、地块和战利品名称 | 仅路径模式、正则、`!`、`*`、数量后缀和原类型路径 |
| AppearanceDebug、PlaneMasterDebug | 可搜索下拉框中的中文平面名称 | 纯英文列表沿用原下拉框，提交原值 |
| NtosPortraitPrinter、PortraitPicker | 已选模式下的画作标题或作者 | 服务端保留 AI 尺寸限制 |
| LibraryVisitor、LibraryConsole、LibraryAdmin | 书名、作者 | 服务端先过滤再分页，保留编号、分类、账号和删除可见性 |

仅匹配 ID、路径、账号、正文或正则的输入维持原行为。支付账户全名核验、命令补全、机器分拣规则、BYOND 原生输入和旧网页不属于 TGUI 名称检索。

## 图书馆

[图书馆查询](library.dm) 保留原有数据库结构。书名和作者分别满足原文或拼音即可，两栏同时填写时需同时满足。候选书目按书号倒序每批读取 256 条，只读取所需字段。用同一组命中书号计算页数并取当前页。

每台终端最多缓存最近一次筛选的命中书号 30 秒。条件、可见范围或本服馆藏版本改变时重新筛选。再次查询或翻页会复核本页记录。其他服务器新增或恢复的图书可能要等缓存过期后重新搜索才能看到。

## 词库维护

参考本地 Ratwood-2.0-KUKUtrans 提交 `4df700fde4` 的 `modular_z121/pinyin/`。沿用的 [字表](readings.json) 来源于 Unicode 17.0 的 Unihan 读音数据，保留 [Unicode 许可](UNICODE-LICENSE.txt)。分组键是空格分隔的可用读音，值是共享这些读音的汉字。

[词组表](phrases.json) 用于游戏专有读音。一个汉字对应一个小写无声调音节，音节间用半角空格，ü 写成 v。匹配优先采用当前位置最长的词组。例如，“舰长”对应 `jian zhang`，因此 `jz` 能命中，`jc` 不会通过“长”的其他读音命中。

<!-- 自定义修改：记录拼音检索入口、原值保护、缓存策略和词库来源 -->
