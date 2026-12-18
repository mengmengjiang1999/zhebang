# 原理论与 Lean 模型对照

189 条原理论 · 669 条蓝字摘录

点击理论名回看蓝字，点击定义或定理查看源码。每行选一条代表定理。范围栏标明采用的解释，反例和可满足性证明也标在这里。

证明只在对应条件下成立。不同期的猜想可以分别检验，不能默认它们同时成立。

## 时空与地理

| 原理论 | 定义 | 代表定理 | 形式化范围 |
|---|---|---|---|
| [小沛环徐州运动](README.md#小沛环徐州运动) | [`World.Laws`](../Zhebang/World.lean#L25) | [`Atlas.visits`](../Zhebang/Atlas.lean#L10) | 四分之一圈采样，任意起点四步内遍历四方。 |
| [时间流速不同](README.md#时间流速不同) | [`Atlas.Periods`](../Zhebang/Atlas.lean#L23) | [`Atlas.changing`](../Zhebang/Atlas.lean#L28) | 徐州、常速、孙策分速，另给后期江东慢速，不把不同时期强并。 |
| [隔江两岸的时间流速](README.md#隔江两岸的时间流速) | [`Atlas.Shores`](../Zhebang/Atlas.lean#L34) | [`Atlas.driftApart`](../Zhebang/Atlas.lean#L37) | 春冬并存和速率不同分别给定，比较同一时段增量。 |
| [新三国道与传送门](README.md#新三国道与传送门) | [`Atlas.Roads`](../Zhebang/Atlas.lean#L45) | [`Atlas.directed`](../Zhebang/Atlas.lean#L49) | 国道通往列出的各站，构造徐州至兖州可通而反向不通的实例。 |
| [西凉的传送门技术](README.md#西凉的传送门技术) | [`Atlas.Leads`](../Zhebang/Atlas.lean#L56) | [`Atlas.sharedLead`](../Zhebang/Atlas.lean#L59) | 技术领先按可达范围解释，授权孙权后不必独占。 |
| [荆州核心传送门](README.md#荆州核心传送门) | [`Network.Charter`](../Zhebang/Network.lean#L19) | [`Atlas.jingChoices`](../Zhebang/Atlas.lean#L64) | 持荆州门权限至少可达两个不同出口。 |
| [街亭传送枢纽](README.md#街亭传送枢纽) | [`Network.Reach`](../Zhebang/Network.lean#L16) | [`Network.twoCities`](../Zhebang/Network.lean#L29) | 以长安和洛阳两条路线表示街亭枢纽。 |
| [传送门与板块漂移](README.md#传送门与板块漂移) | [`SpaceTime.Drift`](../Zhebang/SpaceTime.lean#L71) | [`SpaceTime.fixedExcludesBusy`](../Zhebang/SpaceTime.lean#L74) | 频繁开门触发相对位移，不猜频率阈值。 |
| [祁山、五丈原、陈仓贴在一起](README.md#祁山五丈原陈仓贴在一起) | [`Readings.Cluster`](../Zhebang/Readings.lean#L66) | [`Readings.clusterWithoutShortcut`](../Zhebang/Readings.lean#L77) | 分开连片与两两直通，反例中转点只用于构造。 |
| [渭水特殊领域](README.md#渭水特殊领域) | [`SpaceTime.Wei`](../Zhebang/SpaceTime.lean#L62) | [`SpaceTime.weiCycle`](../Zhebang/SpaceTime.lean#L64) | 特殊领域按渭水形态交替的猜想解释。 |
| [长乐宫连锁酒店](README.md#长乐宫连锁酒店) | [`Atlas.InCapital`](../Zhebang/Atlas.lean#L70) | [`Atlas.otherBranch`](../Zhebang/Atlas.lean#L71) | 许都有分店，同一事件在别处也能拍。 |
| [香炉定律](README.md#香炉定律) | [`Atlas.candidate`](../Zhebang/Atlas.lean#L79) | [`Atlas.confirm`](../Zhebang/Atlas.lean#L80) | 香炉初判，台阶和烛台共同确认布景。 |
| [随身携带的制式大营](README.md#随身携带的制式大营) | [`Atlas.pitch`](../Zhebang/Atlas.lean#L86) | [`Atlas.sameCamp`](../Zhebang/Atlas.lean#L89) | 携带制式大营，需下营且抛出后才自动展开。 |
| [异次元空间船](README.md#异次元空间船) | [`Atlas.liuVoyage`](../Zhebang/Atlas.lean#L101) | [`Atlas.boatVariants`](../Zhebang/Atlas.lean#L104) | 刘备乘船去江东，区分是否进入异次元空间。 |
| [异次元空间与不可选中](README.md#异次元空间与不可选中) | [`Scenes.selectable`](../Zhebang/Scenes.lean#L72) | [`Atlas.pocketShield`](../Zhebang/Atlas.lean#L109) | 躲入异次元空间后无论醉否均不可选。 |

## 曹氏兵法与胜负

| 原理论 | 定义 | 代表定理 | 形式化范围 |
|---|---|---|---|
| [曹氏十六字兵法（ELO机制）](README.md#曹氏十六字兵法elo机制) | [`Doctrine.Sixteen`](../Zhebang/Doctrine.lean#L12) | [`Doctrine.matchesElo`](../Zhebang/Doctrine.lean#L16) | 四句按原顺序编码，证明与天意启用的普通胜负规则等价。 |
| [哀兵的伤亡人数判定](README.md#哀兵的伤亡人数判定) | [`Readings.CountOnly`](../Zhebang/Readings.lean#L14) | [`Readings.sameRebound`](../Zhebang/Readings.lean#L21) | 同人数换名单不改变哀兵结算，不设人数阈值。 |
| [曹操的垫子战术](README.md#曹操的垫子战术) | [`Doctrine.Cushion`](../Zhebang/Doctrine.lean#L27) | [`Doctrine.sizeIndependent`](../Zhebang/Doctrine.lean#L39) | 明确区分小败和大胜，胜负交替不能保证幅度。 |
| [陆逊延迟结算哀兵](README.md#陆逊延迟结算哀兵) | [`Doctrine.release`](../Zhebang/Doctrine.lean#L47) | [`Doctrine.deferred`](../Zhebang/Doctrine.lean#L50) | 延迟任意正层数，双方叠层，采用关键场一次清空的解释。 |
| [汉中禁魔领域](README.md#汉中禁魔领域) | [`Doctrine.homeSelectable`](../Zhebang/Doctrine.lean#L57) | [`Doctrine.cancelled`](../Zhebang/Doctrine.lean#L58) | 禁魔时解除老家保护，连续败局可绕过保底与十六字兵法。 |
| [汉中胜负规则](README.md#汉中胜负规则) | [`Regions.Hanzhong`](../Zhebang/Regions.lean#L9) | [`Doctrine.preserved`](../Zhebang/Doctrine.lean#L68) | 胜负保持，骄哀延续到下一场，规则可合成。 |
| [事不过三](README.md#事不过三) | [`Doctrine.dayOrAttempt`](../Zhebang/Doctrine.lean#L73) | [`Doctrine.differentLimits`](../Zhebang/Doctrine.lean#L75) | 第三天和第四次用不同计数口径，另有连败弱读法。 |
| [中军大寨与败阵判定](README.md#中军大寨与败阵判定) | [`Settlement.Judge`](../Zhebang/Settlement.lean#L42) | [`Settlement.linked`](../Zhebang/Settlement.lean#L45) | 限此幕，中军大寨失守触发双方哀骄结算。 |
| [日行三百里与荆州加成](README.md#日行三百里与荆州加成) | [`Pace.baseline`](../Zhebang/Pace.lean#L7) | [`Pace.rates`](../Zhebang/Pace.lean#L15) | 日行三百里，荆州加百里，与是否有益州无关。 |
| [曹操普通部队日行五百里](README.md#曹操普通部队日行五百里) | [`Pace.caoOrdinary`](../Zhebang/Pace.lean#L21) | [`Pace.beyondJing`](../Zhebang/Pace.lean#L23) | 普通部队五百里作为个案，超过仅有荆州加成的速度。 |
| [星夜赶路加成](README.md#星夜赶路加成) | [`Pace.baseline`](../Zhebang/Pace.lean#L7) | [`Pace.nightRange`](../Zhebang/Pace.lean#L30) | 星夜正加成，日间可受限，不能唯一确定幅度。 |
| [星夜不能处决](README.md#星夜不能处决) | [`Narrative.Night`](../Zhebang/Narrative.lean#L69) | [`Narrative.distinction`](../Zhebang/Narrative.lean#L70) | 星夜可赶路而不可处决。 |
| [伏兵无视距离](README.md#伏兵无视距离) | [`Doctrine.sceneChange`](../Zhebang/Doctrine.lean#L80) | [`Doctrine.fixedFrame`](../Zhebang/Doctrine.lean#L81) | 只在触发时按固定位置刷新，原距离不影响结果。 |
| [野生中立伏兵不下山](README.md#野生中立伏兵不下山) | [`Claims.Wild`](../Zhebang/Claims.lean#L60) | [`Claims.highOnly`](../Zhebang/Claims.lean#L61) | 野生中立伏兵只能出现在山上。 |
| [荆益连携与无尽资源](README.md#荆益连携与无尽资源) | [`Discoveries.Geography`](../Zhebang/Discoveries.lean#L14) | [`Doctrine.neitherAlone`](../Zhebang/Doctrine.lean#L86) | 采纳折棒修订，两州齐备是必要条件。 |
| [诸葛亮的人体炼成术](README.md#诸葛亮的人体炼成术) | [`Conversion.CanMake`](../Zhebang/Conversion.lean#L51) | [`Conversion.unlimited`](../Zhebang/Conversion.lean#L54) | 任意规模对应钱粮代价，库存无上界时可满足任意规模。 |
| [陆逊的火无敌光环](README.md#陆逊的火无敌光环) | [`Regions.Fire`](../Zhebang/Regions.lean#L62) | [`Regions.suppression`](../Zhebang/Regions.lean#L65) | 获得光环且未被压制时火伤归零。 |
| [长安洛阳联动](README.md#长安洛阳联动) | [`Claims.Twin`](../Zhebang/Claims.lean#L56) | [`Claims.singleCity`](../Zhebang/Claims.lean#L57) | 把反问作为必要条件，单城不足以掉血。 |

## 人物与化身

| 原理论 | 定义 | 代表定理 | 形式化范围 |
|---|---|---|---|
| [人均分身术](README.md#人均分身术) | [`Ensemble.CanSplit`](../Zhebang/Ensemble.lean#L12) | [`Ensemble.possibleForAll`](../Zhebang/Ensemble.lean#L15) | 任意人物类型都有双身模型，区分能分身和实际同框。 |
| [标袁绍和界袁绍](README.md#标袁绍和界袁绍) | [`Ensemble.edition`](../Zhebang/Ensemble.lean#L26) | [`Ensemble.yuanEditions`](../Zhebang/Ensemble.lean#L29) | 渤海标袁绍、平阳界袁绍，两种外观共用操作者。 |
| [孙坚的降智光环](README.md#孙坚的降智光环) | [`Ensemble.SunField`](../Zhebang/Ensemble.lean#L35) | [`Ensemble.outOfRange`](../Zhebang/Ensemble.lean#L37) | 采纳孙坚光环猜想，范围内所有人智力下降。 |
| [貂蝉瞬移](README.md#貂蝉瞬移) | [`Ensemble.Jump`](../Zhebang/Ensemble.lean#L49) | [`Ensemble.diao`](../Zhebang/Ensemble.lean#L50) | 以同一剧情时刻跨地点表示瞬移，不推定国道权限。 |
| [荀彧忠臣反贼横跳](README.md#荀彧忠臣反贼横跳) | [`Cast.replay`](../Zhebang/Cast.lean#L39) | [`Ensemble.xun`](../Zhebang/Ensemble.lean#L59) | 重放变色和定格事件，锁定后始终是忠臣。 |
| [袁绍采纳最后一个意见](README.md#袁绍采纳最后一个意见) | [`Claims.yuan`](../Zhebang/Claims.lean#L28) | [`Claims.lastWord`](../Zhebang/Claims.lean#L29) | 依次采纳提议，末项覆盖先前意见。 |
| [糜芳自动跟随](README.md#糜芳自动跟随) | [`Claims.Follow`](../Zhebang/Claims.lean#L37) | [`Ensemble.miFang`](../Zhebang/Ensemble.lean#L105) | 糜芳与刘备位置同步，不要求职业同步。 |
| [孙乾跨阵营打工](README.md#孙乾跨阵营打工) | [`Casting.credits`](../Zhebang/Casting.lean#L23) | [`Ensemble.workRecord`](../Zhebang/Ensemble.lean#L67) | 曹孙刘三家都有工作记录，列出代演与兼职。 |
| [唐小虎转正与兼职](README.md#唐小虎转正与兼职) | [`Casting.tangLater`](../Zhebang/Casting.lean#L57) | [`Casting.tangCareer`](../Zhebang/Casting.lean#L59) | 正职蒋钦，兼职不覆盖正职。 |
| [文关羽孙乾、武关羽周仓](README.md#文关羽孙乾武关羽周仓) | [`ThreeGuan.Law`](../Zhebang/ThreeGuan.lean#L40) | [`Ensemble.reunion`](../Zhebang/Ensemble.lean#L86) | 孙乾、周仓分别对应文武，必须在关羽下线前归位。多数代演见 Ensemble.majority。 |
| [关羽的其他化身](README.md#关羽的其他化身) | [`Ensemble.Other`](../Zhebang/Ensemble.lean#L92) | [`Ensemble.guest`](../Zhebang/Ensemble.lean#L93) | 排除本体和两位常驻后剩下临时化身。 |
| [孙乾周仓替关羽折寿](README.md#孙乾周仓替关羽折寿) | [`ThreeGuan.cost`](../Zhebang/ThreeGuan.lean#L55) | [`Ensemble.substitutes`](../Zhebang/Ensemble.lean#L97) | 每镜头折损一单位，本体缺席时由两位常驻者分担。 |
| [黄忠的被动技能](README.md#黄忠的被动技能) | [`Characters.Triggers`](../Zhebang/Characters.lean#L67) | [`Ensemble.laugh`](../Zhebang/Ensemble.lean#L110) | 黄忠笑声被动发动后变脸。 |
| [鲁肃的老实人光环](README.md#鲁肃的老实人光环) | [`Ensemble.SuField`](../Zhebang/Ensemble.lean#L114) | [`Ensemble.candor`](../Zhebang/Ensemble.lean#L116) | 光环开启时附近人说实话，不约束鲁肃本人。 |
| [曹操能闻出情报真假](README.md#曹操能闻出情报真假) | [`Scenes.Reads`](../Zhebang/Scenes.lean#L49) | [`Scenes.sameTone`](../Zhebang/Scenes.lean#L52) | 曹操的嗅觉读出情报真值。 |
| [许攸的顺风耳](README.md#许攸的顺风耳) | [`Ensemble.audible`](../Zhebang/Ensemble.lean#L125) | [`Ensemble.xuYou`](../Zhebang/Ensemble.lean#L126) | 取顺风耳的千里读法，覆盖范围内较短距离。 |
| [江东之主轮班制](README.md#江东之主轮班制) | [`Fate.Shifts`](../Zhebang/Fate.lean#L7) | [`Fate.sharedAndChanging`](../Zhebang/Fate.lean#L10) | 江东之主可同时多人当班，值班集合发生变化。 |
| [孙权锁定技祸首](README.md#孙权锁定技祸首) | [`Narrative.Huoshou`](../Zhebang/Narrative.lean#L6) | [`Ensemble.rotation`](../Zhebang/Ensemble.lean#L140) | 孙权当班必背锅，不推断其下班时一定免责。 |
| [江东大都督的代价](README.md#江东大都督的代价) | [`Fate.Laws`](../Zhebang/Fate.lean#L28) | [`Ensemble.price`](../Zhebang/Ensemble.lean#L148) | 每位大都督任内持续被侵蚀，寿命低于基准。 |
| [陈宫与蛐蛐心灵相通](README.md#陈宫与蛐蛐心灵相通) | [`Ensemble.Cricket`](../Zhebang/Ensemble.lean#L152) | [`Ensemble.relay`](../Zhebang/Ensemble.lean#L153) | 蛐蛐探到的消息传给陈宫，不假定全知。 |
| [半人马华雄](README.md#半人马华雄) | [`Narrative.EcologyLaws`](../Zhebang/Narrative.lean#L60) | [`Ensemble.centaurModel`](../Zhebang/Ensemble.lean#L171) | 华雄归入半人马，与马分属不同类别。 |

## 信息与世界机制

| 原理论 | 定义 | 代表定理 | 形式化范围 |
|---|---|---|---|
| [二人密谋触发窃听](README.md#二人密谋触发窃听) | [`Discoveries.Whisper`](../Zhebang/Discoveries.lean#L53) | [`Discoveries.thirdGuest`](../Zhebang/Discoveries.lean#L56) | 普通二人密谈刷新窃听者，是否听清另计。 |
| [三人会谈规避窃听](README.md#三人会谈规避窃听) | [`Readings.Leak`](../Zhebang/Readings.lean#L46) | [`Readings.thirdGuestRisk`](../Zhebang/Readings.lean#L55) | 加到三人不再刷新，仍可能通过公告泄密。 |
| [天意化身参与密谋](README.md#天意化身参与密谋) | [`Ensemble.mortalCount`](../Zhebang/Ensemble.lean#L182) | [`Ensemble.mixedPair`](../Zhebang/Ensemble.lean#L185) | 同一人和化身的组合按是否计入化身可能触发或失效。 |
| [庞统耳语负负得正](README.md#庞统耳语负负得正) | [`Ensemble.overheard`](../Zhebang/Ensemble.lean#L191) | [`Ensemble.whisperBoundary`](../Zhebang/Ensemble.lean#L195) | 耳语同时屏蔽听清和公告是强读法，分别撤掉条件检验泄密分支。 |
| [大庭广众密谋](README.md#大庭广众密谋) | [`Fate.Channels`](../Zhebang/Fate.lean#L80) | [`Fate.remoteOnly`](../Zhebang/Fate.lean#L83) | 公开密谋现场听不见，不排除经公告得知。 |
| [玉玺诏令与世界公告](README.md#玉玺诏令与世界公告) | [`Ensemble.Edict`](../Zhebang/Ensemble.lean#L203) | [`Ensemble.publicDecree`](../Zhebang/Ensemble.lean#L204) | 玉玺诏令触发公告，无需现场听见。 |
| [群众附和机制](README.md#群众附和机制) | [`Discoveries.Chorus`](../Zhebang/Discoveries.lean#L136) | [`Discoveries.noFixedReply`](../Zhebang/Discoveries.lean#L138) | 群众附和当前意见，面对相反意见无法保持同一答复。 |
| [对话无缝衔接](README.md#对话无缝衔接) | [`Narrative.Seamless`](../Zhebang/Narrative.lean#L33) | [`Narrative.skippedDays`](../Zhebang/Narrative.lean#L34) | 相邻对白不隔帧，剧情时间仍可跳跃。 |
| [千里眼与顺风耳](README.md#千里眼与顺风耳) | [`Ensemble.perceptive`](../Zhebang/Ensemble.lean#L124) | [`Ensemble.jiangWei`](../Zhebang/Ensemble.lean#L129) | 姜维至少百里眼，若不满千里则按二选一假设有顺风耳。 |
| [一提酒就忘事](README.md#一提酒就忘事) | [`Narrative.Attention`](../Zhebang/Narrative.lean#L25) | [`Ensemble.forgotten`](../Zhebang/Ensemble.lean#L157) | 提酒清空待办，不同原始列表变成同一结果。 |
| [军杖与自愈](README.md#军杖与自愈) | [`Traits.Recovery`](../Zhebang/Traits.lean#L47) | [`Traits.unchangedAbsence`](../Zhebang/Traits.lean#L50) | 挨军杖者能恢复，不从中推出复活。 |
| [女婿与奴隶契约](README.md#女婿与奴隶契约) | [`Fate.Possibilities`](../Zhebang/Fate.lean#L65) | [`Fate.contractOptional`](../Zhebang/Fate.lean#L95) | 成为女婿后有缔约与不缔约的分支。 |
| [马的光合作用](README.md#马的光合作用) | [`Ensemble.Pasture`](../Zhebang/Ensemble.lean#L162) | [`Ensemble.horseRule`](../Zhebang/Ensemble.lean#L167) | 光照维生的马无需粮食且有自繁殖能力，不外推给半人马。 |
| [虚空诸侯](README.md#虚空诸侯) | [`Assembly.Meeting`](../Zhebang/Assembly.lean#L14) | [`Assembly.exactlyTwo`](../Zhebang/Assembly.lean#L22) | 排除曹刘两名来宾后，恰缺两路当且仅当席位无重复。 |

## 天意与灵魂锁链

| 原理论 | 定义 | 代表定理 | 形式化范围 |
|---|---|---|---|
| [天意与世界收束](README.md#天意与世界收束) | [`Signals.Converges`](../Zhebang/Signals.lean#L17) | [`Return.sameEnding`](../Zhebang/Return.lean#L10) | 同一剧本的不同路径在关键节点收束。 |
| [世界规则污染与先果后因](README.md#世界规则污染与先果后因) | [`Return.render`](../Zhebang/Return.lean#L16) | [`Return.priority`](../Zhebang/Return.lean#L19) | 污染时由给定结果重写过程，普通分支保留原路径。跳步实例见 Return.skip。 |
| [三足支撑世界](README.md#三足支撑世界) | [`Relics.Tripod`](../Zhebang/Relics.lean#L71) | [`Relics.beforeEnd`](../Zhebang/Relics.lean#L74) | 关键节点前世界完好要求至少三足，允许节点后统一。 |
| [庞统的落凤坡节点](README.md#庞统的落凤坡节点) | [`Cycles.Script`](../Zhebang/Cycles.lean#L50) | [`Return.fall`](../Zhebang/Return.lean#L39) | 原事件或替代事件均收束至落凤坡，不依赖下一场胜负。 |
| [玉玺是天意之力的实质化](README.md#玉玺是天意之力的实质化) | [`Return.Mandate`](../Zhebang/Return.lean#L46) | [`Return.moreThanPuppet`](../Zhebang/Return.lean#L48) | 将实质化解释为承载四项权能，区别于仅有部分能力的傀儡。 |
| [玉箫沟通阴阳](README.md#玉箫沟通阴阳) | [`Relics.Jade`](../Zhebang/Relics.lean#L34) | [`Return.flute`](../Zhebang/Return.lean#L55) | 玉箫响则天意在场且可见亡者，不推出复活。 |
| [天意降临与大魏合唱团](README.md#天意降临与大魏合唱团) | [`Return.reversal`](../Zhebang/Return.lean#L59) | [`Return.downpour`](../Zhebang/Return.lean#L60) | 以无雨转暴雨表示合唱改变天意，维持仪式作为附加条件。 |
| [临终感知天意](README.md#临终感知天意) | [`Fate.Last`](../Zhebang/Fate.lean#L44) | [`Fate.lastNoLoop`](../Zhebang/Fate.lean#L46) | 临终感知和风险上升，不能反向也满足同一关系。 |
| [观测天意的代价](README.md#观测天意的代价) | [`Providence.Costs`](../Zhebang/Providence.lean#L37) | [`Providence.finiteUses`](../Zhebang/Providence.lean#L40) | 观测消耗有限余额，每次至少一抽象单位。 |
| [司马懿失去护佑与衰老](README.md#司马懿失去护佑与衰老) | [`Return.wearAt`](../Zhebang/Return.lean#L64) | [`Return.acceleratedAge`](../Zhebang/Return.lean#L66) | 以保护结束为分界，比较司马懿前后的老化速率。 |
| [老太监与天意化身](README.md#老太监与天意化身) | [`Return.Eunuch`](../Zhebang/Return.lean#L73) | [`Return.detachedYetLimited`](../Zhebang/Return.lean#L74) | 老太监化身有超然视角但仍非全知。 |
| [王允是天意傀儡](README.md#王允是天意傀儡) | [`Return.wangYun`](../Zhebang/Return.lean#L77) | [`Return.psychic`](../Zhebang/Return.lean#L78) | 王允可同时具备心灵感应与瞬移，不必具备玉玺的全部能力。 |
| [桃园结义与灵魂锁链](README.md#桃园结义与灵魂锁链) | [`Return.Peach`](../Zhebang/Return.lean#L84) | [`Return.missingLine`](../Zhebang/Return.lean#L86) | 关张各自说出两句为必要条件，任一人缺一句则不能缔结。 |
| [灵魂锁链与复仇](README.md#灵魂锁链与复仇) | [`Return.reckoning`](../Zhebang/Return.lean#L94) | [`Return.fork`](../Zhebang/Return.lean#L98) | 达侵蚀阈值后成功复仇仍有豁免与结算两个分支。 |

## 轮回与周目

| 原理论 | 定义 | 代表定理 | 形式化范围 |
|---|---|---|---|
| [衔尾蛇与周目重启](README.md#衔尾蛇与周目重启) | [`Return.cycleStart`](../Zhebang/Return.lean#L110) | [`Return.endless`](../Zhebang/Return.lean#L114) | 统一后回到董卓开局，对任意周目证明三阶段循环可继续。 |
| [轮回记忆碎片](README.md#轮回记忆碎片) | [`Return.Minority`](../Zhebang/Return.lean#L126) | [`Return.memoryExample`](../Zhebang/Return.lean#L129) | 用少于空白者解释少数，构造空白、碎片和能沟通天意的保留者共存实例。 |
| [刘备摆烂与曹操疯狂](README.md#刘备摆烂与曹操疯狂) | [`Return.response`](../Zhebang/Return.lean#L137) | [`Return.sameKnowledge`](../Zhebang/Return.lean#L141) | 同样保留较多记忆且知道结局不可违，刘备和曹操反应不同。 |
| [死亡与轮回间歇](README.md#死亡与轮回间歇) | [`Return.Intermission`](../Zhebang/Return.lean#L151) | [`Return.breakExists`](../Zhebang/Return.lean#L152) | 下线到下一周目间才可休息，不要求下线后必定休息。 |
| [不同周目的会盟修正](README.md#不同周目的会盟修正) | [`Return.assembly`](../Zhebang/Return.lean#L157) | [`Return.corrected`](../Zhebang/Return.lean#L158) | 天意修正为十八路，仍允许袁绍召集且曹操不列席。 |

## 时空与地理

| 原理论 | 定义 | 代表定理 | 形式化范围 |
|---|---|---|---|
| [东海龙王袁术](README.md#东海龙王袁术) | [`DragonKing.Laws`](../Zhebang/DragonKing.lean#L14) | [`DragonKing.reading`](../Zhebang/DragonKing.lean#L19) | 采用折棒对徐州东面的海域解释，袁术是东海龙王，驻东海龙宫，可派虾兵蟹将接管徐州。未断言实际出兵。 |
| [徐州城加六郡](README.md#徐州城加六郡) | [`Geography.xuIndex`](../Zhebang/Geography.lean#L8) | [`Geography.separate`](../Zhebang/Geography.lean#L12) | 徐州城与六郡分开列项，不据此判断现实辖区是否重叠。 |
| [州郡县城关混用](README.md#州郡县城关混用) | [`Geography.mixed`](../Zhebang/Geography.lean#L19) | [`Geography.xuzhouMixed`](../Zhebang/Geography.lean#L22) | 同一地名可有多种称法。检验徐州兼称城和关，不要求地名固定对应一种区划。 |
| [各州板块持续漂移](README.md#各州板块持续漂移) | [`Geography.mobile`](../Zhebang/Geography.lean#L28) | [`Geography.notStationary`](../Zhebang/Geography.lean#L31) | 各州位置可持续变化，不设方向和速率。与重看第八期的传送门触发说分开。 |
| [汉中十二郡囊括雍凉关中](README.md#汉中十二郡囊括雍凉关中) | [`Geography.Hanzhong`](../Zhebang/Geography.lean#L41) | [`Geography.hanReading`](../Zhebang/Geography.lean#L46) | 分别记录十二郡、囊括雍凉关中、与中原接壤三项说法，不补造郡名。 |
| [全天下都在中原](README.md#全天下都在中原) | [`Geography.allPlains`](../Zhebang/Geography.lean#L52) | [`Geography.examples`](../Zhebang/Geography.lean#L54) | 按重看第七期的夸张说法，徐州、襄阳和江东都可以称作中原。 |
| [武都是中立城池](README.md#武都是中立城池) | [`Geography.wuduCompatible`](../Zhebang/Geography.lean#L61) | [`Geography.neutralPossible`](../Zhebang/Geography.lean#L64) | 按折棒的解读，蜀军仍在攻城，魏军也接到攻城命令。中立与魏有两种解释均与这些条件相容。 |
| [江东亡灵骑士越界修正](README.md#江东亡灵骑士越界修正) | [`Echoes.Rider`](../Zhebang/Echoes.lean#L17) | [`Echoes.noReturn`](../Zhebang/Echoes.lean#L23) | 限错位时间线留下的江东亡灵。越界后遭天意修正，抹杀状态持续。沿用已有模型。 |
| [张飞古城三百里无敌领域](README.md#张飞古城三百里无敌领域) | [`Fields.ancientCity`](../Zhebang/Fields.lean#L5) | [`Fields.yuanRoute`](../Zhebang/Fields.lean#L7) | 半径三百里内无人敢惹。按折棒给出的两段距离上界及路径假设核验袁绍，许昌只收录为解说判断。 |
| [陆逊无限连营](README.md#陆逊无限连营) | [`Fields.camps`](../Zhebang/Fields.lean#L12) | [`Fields.noLastCamp`](../Zhebang/Fields.lean#L14) | 每布置一批仍能再增加营寨。不固定每批数量、间隔或工期。 |
| [上方谷天意结界](README.md#上方谷天意结界) | [`Fields.valley`](../Zhebang/Fields.lean#L18) | [`Fields.exitRequiresEnd`](../Zhebang/Fields.lean#L20) | 折棒猜想结界维持时无法出谷，解除后能否逃出另论。 |
| [赵云解说结界](README.md#赵云解说结界) | [`Fields.dialogue`](../Zhebang/Fields.lean#L24) | [`Fields.slower`](../Zhebang/Fields.lean#L26) | 仅取对话拖延、外敌减速的猜想。识别稿“降低至110%”与减速语义不合，不指定倍率。 |
| [南郡城退路越走越长](README.md#南郡城退路越走越长) | [`Fields.retreat`](../Zhebang/Fields.lean#L30) | [`Fields.notShorter`](../Zhebang/Fields.lean#L32) | 周瑜入城两步却久退不出。只记录退路拉长这一反问式猜想。 |
| [张郃闯营昼夜结界](README.md#张郃闯营昼夜结界) | [`Fields.campShift`](../Zhebang/Fields.lean#L38) | [`Fields.changed`](../Zhebang/Fields.lean#L40) | 折棒提出时区差、结界等备选解释。只核验夜转昼的标签变化。 |
| [江东墓地随版本刷新](README.md#江东墓地随版本刷新) | [`Fields.cemetery`](../Zhebang/Fields.lean#L46) | [`Fields.notUnique`](../Zhebang/Fields.lean#L49) | 镜头位置相同，墓的身份可以不同。位置不能唯一确定墓主。 |
| [夷陵两千里空间结界](README.md#夷陵两千里空间结界) | [`Regions.Barrier`](../Zhebang/Regions.lean#L40) | [`Regions.longDetour`](../Zhebang/Regions.lean#L48) | 路程与有效推进分开。结界未破可行两千里而无进展，抵达建业必须先破结界。 |
| [夷陵关隘投影拼接](README.md#夷陵关隘投影拼接) | [`Regions.Projection`](../Zhebang/Regions.lean#L52) | [`Regions.mixed`](../Zhebang/Regions.lean#L53) | 同一山脉可同时投影落凤坡与洛阳关。 |
| [刘备徐州城内无敌](README.md#刘备徐州城内无敌) | [`Regions.Shield`](../Zhebang/Regions.lean#L34) | [`Regions.mustLeave`](../Zhebang/Regions.lean#L35) | 在徐州城内不会被消灭，出城只是必要条件。 |
| [传送门空间扭曲后遗症](README.md#传送门空间扭曲后遗症) | [`Network.SideEffects`](../Zhebang/Network.lean#L65) | [`Network.localOnly`](../Zhebang/Network.lean#L66) | 区分局部颤动与板块漂移。局部扭曲可以单独出现。 |
| [各地传送门与巴陵往返](README.md#各地传送门与巴陵往返) | [`Portals.examples`](../Zhebang/Portals.lean#L15) | [`Portals.returnTrip`](../Zhebang/Portals.lean#L19) | 逐例区分未指明方向、只提单程、明确往返。鲁肃往返巴陵的另一端未命名。不主张各期门同时开放。 |
| [马腾传送门落点偏离许昌](README.md#马腾传送门落点偏离许昌) | [`Portals.offset`](../Zhebang/Portals.lean#L26) | [`Portals.outside`](../Zhebang/Portals.lean#L28) | 折棒猜测落点在城外，仍有路程。日行三百里不等于还剩三百里。 |
| [荆州核心传送门迁到樊城](README.md#荆州核心传送门迁到樊城) | [`Portals.fanHub`](../Zhebang/Portals.lean#L34) | [`Portals.destinations`](../Zhebang/Portals.lean#L36) | 按迁址反问列举从樊城通向江东或汉中的备选出口，不认定发生了迁址。 |
| [推进到固定地点解锁长安传送门](README.md#推进到固定地点解锁长安传送门) | [`Portals.unlock`](../Zhebang/Portals.lean#L42) | [`Portals.locked`](../Zhebang/Portals.lean#L44) | 到达未指名的触发点可开启长安路线。不要求所有路线都经此处。 |
| [袁绍忽近忽远](README.md#袁绍忽近忽远) | [`Locations.invitations`](../Zhebang/Locations.lean#L8) | [`Locations.moves`](../Zhebang/Locations.lean#L12) | 把折棒设想的渤海、平阳、幽州、西凉列为四次位置采样，只查位置变化，不给移动速度。 |
| [长沙高速时区](README.md#长沙高速时区) | [`Locations.changsha`](../Zhebang/Locations.lean#L18) | [`Locations.faster`](../Zhebang/Locations.lean#L20) | 对照报功的十九天与折棒数的两天，不断言从受命和从抵达开始计时是同一起点。 |
| [长安洛阳道随机刷新中立伏兵](README.md#长安洛阳道随机刷新中立伏兵) | [`Locations.ambush`](../Zhebang/Locations.lean#L26) | [`Locations.notGuaranteed`](../Zhebang/Locations.lean#L28) | 仅针对折棒所说的长安至洛阳路段，将随机刷新弱读为可出现也可不出现。 |
| [国道传送点批量刷新窃听角色](README.md#国道传送点批量刷新窃听角色) | [`Network.Multiplicity`](../Zhebang/Network.lean#L50) | [`Network.groupSpawn`](../Zhebang/Network.lean#L53) | 沿用多人刷新模型，二人谈话可以同时刷新多个角色，不断言每条道路都有这种效果。 |
| [芒砀山在长安与洛阳之间](README.md#芒砀山在长安与洛阳之间) | [`Mangdang.between`](../Zhebang/Mangdang.lean#L11) | [`Mangdang.westOfLuoyang`](../Zhebang/Mangdang.lean#L14) | 取折棒按新三叙述给出的东西次序，长安、芒砀山、洛阳依次向东。仅凭必经台词不能确定方位。 |
| [曹操搬山秘术](README.md#曹操搬山秘术) | [`Mangdang.Relocation`](../Zhebang/Mangdang.lean#L19) | [`Mangdang.changed`](../Zhebang/Mangdang.lean#L24) | 第 072 期并列刘张瞬移与曹操搬山，第 073 期沿用搬山说。按该解释，原在长安和洛阳之间的芒砀山被移到徐州。 |
| [许昌在兖州](README.md#许昌在兖州) | [`Districts.xuchang`](../Zhebang/Districts.lean#L8) | [`Districts.capitalNotYu`](../Zhebang/Districts.lean#L11) | 按折棒多次确认的剧中口径，许昌又称许都，归兖州。第 038 期把许县和许昌拆开的反问另看。 |
| [汝南郡在冀州境内](README.md#汝南郡在冀州境内) | [`Districts.runan`](../Zhebang/Districts.lean#L9) | [`Districts.runanNotYu`](../Zhebang/Districts.lean#L16) | 登记折棒所说的剧中归属。豫州是对照背景，未假设汝南在剧中移动。 |
| [黄河渡向北八十里到汝南](README.md#黄河渡向北八十里到汝南) | [`Districts.Crossing`](../Zhebang/Districts.lean#L22) | [`Districts.pastFerry`](../Zhebang/Districts.lean#L27) | 由渡口向北八十里到汝南，再往前到冀州首府。另一次不足二百里的“此处”不替换为渡口。 |
| [徐州是兖州和豫州的结合体](README.md#徐州是兖州和豫州的结合体) | [`Districts.composite`](../Zhebang/Districts.lean#L31) | [`Districts.bothParts`](../Zhebang/Districts.lean#L33) | 第 029 期另一个猜想。只编码陶谦辖地的两块组成，不与东海龙王解释合并。 |
| [小沛归属随位置变化](README.md#小沛归属随位置变化) | [`Districts.membership`](../Zhebang/Districts.lean#L37) | [`Districts.differentSites`](../Zhebang/Districts.lean#L40) | 按折棒猜想，小沛此前算徐州的一部分，转到历史小沛所在处时不算。未指定哪个方位对应哪种归属。 |
| [徐州小沛双重罗生门](README.md#徐州小沛双重罗生门) | [`Districts.doubleGate`](../Zhebang/Districts.lean#L45) | [`Districts.mutualShield`](../Zhebang/Districts.lean#L48) | 两地互为屏障。任何一地失守都会让另一地失去屏障，未声称同步陷落。 |
| [袁术与曹操攻徐州的不同前置条件](README.md#袁术与曹操攻徐州的不同前置条件) | [`Districts.Approach`](../Zhebang/Districts.lean#L52) | [`Districts.distinctApproaches`](../Zhebang/Districts.lean#L57) | 袁术攻徐州要先打小沛，曹操攻徐州无此要求，曹操打袁术也可不管徐州。 |
| [每州都有同名城，攻下一城全州投降](README.md#每州都有同名城攻下一城全州投降) | [`Counties.Conquest`](../Zhebang/Counties.lean#L5) | [`Counties.oneCitySuffices`](../Zhebang/Counties.lean#L9) | 按第 032 期的概括，攻克同名城便触发全州转阵营。同名城大概率为州治只作猜测。 |
| [冀州府的三种含义](README.md#冀州府的三种含义) | [`Counties.jiOffice`](../Zhebang/Counties.lean#L21) | [`Counties.multipleSenses`](../Zhebang/Counties.lean#L26) | 州府可指全州。“一座”引出府宅初判，随后的城池台词使折棒改读为冀州城。 |
| [西川十二郡与首播版五十四郡](README.md#西川十二郡与首播版五十四郡) | [`Counties.westCount`](../Zhebang/Counties.lean#L34) | [`Counties.differentCounts`](../Zhebang/Counties.lean#L38) | 按折棒对照，所看版本为十二郡，首播版为五十四郡。原著的五十四州另计。 |
| [当阳三郡从陶谦手中归入冀州](README.md#当阳三郡从陶谦手中归入冀州) | [`Counties.dangyang`](../Zhebang/Counties.lean#L45) | [`Counties.changedClaim`](../Zhebang/Counties.lean#L47) | 分开陶谦的主张与折棒转述的首播版归属。韩馥占据三郡导致改辖是折棒的猜想。 |
| [刘表的冀州三城飞地](README.md#刘表的冀州三城飞地) | [`Counties.Enclave`](../Zhebang/Counties.lean#L53) | [`Counties.threeCities`](../Zhebang/Counties.lean#L58) | 第 017 期台词只许诺三城，采用折棒后续回顾才有已经转交的说法。 |
| [徐州对袁绍刘表袁术都是飞地](README.md#徐州对袁绍刘表袁术都是飞地) | [`Counties.detached`](../Zhebang/Counties.lean#L65) | [`Counties.bothYuan`](../Zhebang/Counties.lean#L67) | 限定第 033 期列举的驻地和假设接管情境，不与东海龙王版本强行合并。 |
| [新三独有的黾郡](README.md#新三独有的黾郡) | [`Counties.minRank`](../Zhebang/Counties.lean#L74) | [`Counties.minInEpisode`](../Zhebang/Counties.lean#L76) | 按白字取黾郡之名。仅记录折棒对剧中郡名和他听过的黾县的比较，未考证历史。 |
| [荆南四郡都是长沙的分身](README.md#荆南四郡都是长沙的分身) | [`Counties.clones`](../Zhebang/Counties.lean#L83) | [`Counties.sameView`](../Zhebang/Counties.lean#L86) | 取其他三郡是长沙分身的玩笑，只编码外观相同，保留四个地名。 |
| [曹操的驻地始终是许昌](README.md#曹操的驻地始终是许昌) | [`Counties.seat`](../Zhebang/Counties.lean#L93) | [`Counties.notYe`](../Zhebang/Counties.lean#L95) | 按第 224 期的说法，许昌承担魏王驻地的叙事功能，邺城未替代它。未假定曹操不能离城。 |
| [许昌的空城技能](README.md#许昌的空城技能) | [`Counties.emptyCapital`](../Zhebang/Counties.lean#L101) | [`Counties.untargetable`](../Zhebang/Counties.lean#L103) | 按折棒猜想，许昌没有守兵时不可选为攻击目标。提出奔袭计划不代表已实际出兵。 |
| [潼关在长安西北、渭水北岸](README.md#潼关在长安西北渭水北岸) | [`Itineraries.Sketch`](../Zhebang/Itineraries.lean#L11) | [`Itineraries.northOfBoth`](../Zhebang/Itineraries.lean#L19) | 按折棒读图，潼关、左冯翊和高陵都在长安西北，潼关在渭水北岸，左冯翊紧挨武功。只记相对位置。 |
| [马超在渭水北岸等曹操](README.md#马超在渭水北岸等曹操) | [`Itineraries.rendezvous`](../Zhebang/Itineraries.lean#L26) | [`Itineraries.sameBank`](../Zhebang/Itineraries.lean#L28) | 只取折棒对交锋后位置的解释。马超在北岸，曹操渡河后也到北岸。 |
| [街亭忽近忽远](README.md#街亭忽近忽远) | [`Itineraries.Jieting`](../Zhebang/Itineraries.lean#L32) | [`Itineraries.noFixedDistance`](../Zhebang/Itineraries.lean#L37) | 把忽近忽远读作解说中的远近对照。只登记远的一次超过三百里，不指定近时里程、共同起点或街亭移动机制。 |
| [袁绍驻地距许昌二百五十里](README.md#袁绍驻地距许昌二百五十里) | [`Itineraries.distanceToXu`](../Zhebang/Itineraries.lean#L41) | [`Itineraries.belowDayMarch`](../Zhebang/Itineraries.lean#L43) | 第 070 期许攸回答袁绍时的距离。第 083 期把另一次行军的剩余距离与先前说法对照，未当成同一测量。 |
| [博望城到博望坡的进军方向](README.md#博望城到博望坡的进军方向) | [`Itineraries.bowang`](../Zhebang/Itineraries.lean#L51) | [`Itineraries.separatePosts`](../Zhebang/Itineraries.lean#L54) | 曹军从博望城往博望坡进军，关平在博望城后等候张飞。保留城与坡的区别。 |
| [苟安返成都的粮道必经新三国道](README.md#苟安返成都的粮道必经新三国道) | [`Itineraries.supplyRoute`](../Zhebang/Itineraries.lean#L60) | [`Itineraries.onTrunk`](../Zhebang/Itineraries.lean#L62) | 采纳折棒对这条返程粮道的猜想。能在传送点遇到魏使不证明搜信报告属实。 |
| [街亭和关羽墓碑都在新三国道上](README.md#街亭和关羽墓碑都在新三国道上) | [`Itineraries.trunk`](../Zhebang/Itineraries.lean#L69) | [`Itineraries.landmarks`](../Zhebang/Itineraries.lean#L71) | 分别登记祭奠镜头与街亭守军抵达时的解说定位。未断言两处相邻。 |
| [小新三国道](README.md#小新三国道) | [`Itineraries.reused`](../Zhebang/Itineraries.lean#L76) | [`Itineraries.bothTimes`](../Zhebang/Itineraries.lean#L78) | 折棒对反复出现的道路镜头的称呼，记录日夜均有使用。未认定它是传送门。 |
| [许昌至荆襄五天](README.md#许昌至荆襄五天) | [`Itineraries.jingEstimate`](../Zhebang/Itineraries.lean#L84) | [`Itineraries.fiveDays`](../Zhebang/Itineraries.lean#L86) | 记录进军计划中的五天，未声称曹军已按时抵达。 |
| [青州粮草一天直达官渡](README.md#青州粮草一天直达官渡) | [`Itineraries.grainEstimate`](../Zhebang/Itineraries.lean#L91) | [`Itineraries.oneDay`](../Zhebang/Itineraries.lean#L94) | 原片只预计明天运到。一天直达是折棒的读法，需假设当天启运。 |
| [西凉到许昌的三种耗时](README.md#西凉到许昌的三种耗时) | [`Itineraries.west`](../Zhebang/Itineraries.lean#L104) | [`Itineraries.distinctVersions`](../Zhebang/Itineraries.lean#L109) | 折棒转述首播版至少二十天，当前版本至少好几天，开传送门则猜测用不了一天。 |
| [荆襄天上人间克制天下无敌](README.md#荆襄天上人间克制天下无敌) | [`Itineraries.jing`](../Zhebang/Itineraries.lean#L114) | [`Itineraries.exceptionInJing`](../Zhebang/Itineraries.lean#L116) | 按折棒的文字游戏，关羽虽号称天下无敌，在天上人间荆襄却失去这项保护。 |
| [新野与荆州府的时间流速不同](README.md#新野与荆州府的时间流速不同) | [`Itineraries.clocks`](../Zhebang/Itineraries.lean#L120) | [`Itineraries.differentReadings`](../Zhebang/Itineraries.lean#L122) | 对照徐庶说的一年与刘表年龄未变，记录两种读数，不把年龄读数直接换成当地真实时长。 |
| [徐州城内慢几百倍](README.md#徐州城内慢几百倍) | [`LocalTime.slowXu`](../Zhebang/LocalTime.lean#L6) | [`LocalTime.slowerInside`](../Zhebang/LocalTime.lean#L9) | 034 先反问、035 回顾沿用。只取至少百倍的弱读法，不给聊天强设时长。046 另说徐州一天等于外界一年。 |
| [时间长河异变与二袁衰老](README.md#时间长河异变与二袁衰老) | [`LocalTime.ageJump`](../Zhebang/LocalTime.lean#L18) | [`LocalTime.sameMagnitude`](../Zhebang/LocalTime.lean#L20) | 折棒以二十年形容袁术年龄读数和袁绍一夜白头，另提吕布长须。只比较前两项的数字，未认定三人同步。 |
| [荆州使用徐州时间与刘表六十四岁](README.md#荆州使用徐州时间与刘表六十四岁) | [`LocalTime.liuBiao`](../Zhebang/LocalTime.lean#L23) | [`LocalTime.noAgeChange`](../Zhebang/LocalTime.lean#L25) | 采用折棒提出的外界过去六年这一分支，只核对两次同为六十四岁的读数，未断言荆州永久停时。 |
| [天意把曹操的十一月同步给江东](README.md#天意把曹操的十一月同步给江东) | [`LocalTime.afterMonths`](../Zhebang/LocalTime.lean#L31) | [`LocalTime.peaches`](../Zhebang/LocalTime.lean#L33) | 天意将曹操一侧的冬季同步到江东。按折棒的三个月推算，无闰月时从农历十一月到次年二月，未假定永久同速。 |
| [葭萌关、西川与江东里面一天外界一月](README.md#葭萌关西川与江东里面一天外界一月) | [`LocalTime.dayForMonth`](../Zhebang/LocalTime.lean#L40) | [`LocalTime.moreOutside`](../Zhebang/LocalTime.lean#L43) | 203 说葭萌关流速快，给出的换算却是当地一天对应外界一月。207 把这组数字用于西川和江东。保留原话方向，月长未定。 |
| [曹魏飞速衰老与刘备阵营容貌不变](README.md#曹魏飞速衰老与刘备阵营容貌不变) | [`LocalTime.ageing`](../Zhebang/LocalTime.lean#L49) | [`LocalTime.contrast`](../Zhebang/LocalTime.lean#L52) | 比较荀彧、程昱、曹操看起来老了二三十岁与诸葛亮、张飞、魏延容貌未改。刘备白须另计，不据妆容断定实际年数。 |
| [刘备取川不到一年按蜀中时间算](README.md#刘备取川不到一年按蜀中时间算) | [`LocalTime.conquest`](../Zhebang/LocalTime.lean#L57) | [`LocalTime.differentScales`](../Zhebang/LocalTime.lean#L60) | 剧中“不到一年”按刘备一侧读，另列折棒用来对照的 214、218 两个年份。只比较年号差。 |
| [樊城城外两个月城内两年](README.md#樊城城外两个月城内两年) | [`LocalTime.fancheng`](../Zhebang/LocalTime.lean#L65) | [`LocalTime.siegeRatio`](../Zhebang/LocalTime.lean#L68) | 报信者说围城两个月。城内两年是折棒的反问，按一年十二个月可读作这一段的十二倍，未推广至其他场次。 |
| [夷陵营寨内外五加三等于半月](README.md#夷陵营寨内外五加三等于半月) | [`LocalTime.yiling`](../Zhebang/LocalTime.lean#L72) | [`LocalTime.missingDays`](../Zhebang/LocalTime.lean#L74) | 折棒合计强攻五天和随后三天，对照台词的半月。按十五天比较相差七天，营内外流速差是猜想。 |
| [曹魏开春与夷陵酷暑](README.md#曹魏开春与夷陵酷暑) | [`LocalTime.seasonGap`](../Zhebang/LocalTime.lean#L82) | [`LocalTime.distinctSeasons`](../Zhebang/LocalTime.lean#L84) | 将曹魏家书所报春雨和夷陵战场暑热分开。只核对季节标签，来信可能延迟。 |
| [十八路诸侯不到半个时辰行军六百里](README.md#十八路诸侯不到半个时辰行军六百里) | [`Marches.coalition`](../Zhebang/Marches.lean#L5) | [`Marches.rocket`](../Zhebang/Marches.lean#L7) | 按折棒的反问，若六百里用时不到半个时辰，则平均每时辰超过一千二百里。原片只分别给出距离和将到的消息。 |
| [神行太保陶商三日四千里到五千里](README.md#神行太保陶商三日四千里到五千里) | [`Marches.tao`](../Zhebang/Marches.lean#L17) | [`Marches.revisions`](../Zhebang/Marches.lean#L23) | 032 先估三天四千里，加上刘表改成五千里，见陶商先于刘备回来又说五千里也不够。只比较估算，未当作实测。 |
| [冀州哨骑日行千里](README.md#冀州哨骑日行千里) | [`Marches.scout`](../Zhebang/Marches.lean#L29) | [`Marches.scoutComparison`](../Zhebang/Marches.lean#L31) | 折棒以曹军奔袭五百里途中仍收到冀州回报调侃哨骑日行千里。039 再说一天一千里绰绰有余，取下界。 |
| [孙策三天纵横八百里后立即攻城](README.md#孙策三天纵横八百里后立即攻城) | [`Marches.sunCe`](../Zhebang/Marches.lean#L36) | [`Marches.sunTotal`](../Zhebang/Marches.lean#L38) | 以三天八百里总量比较，并记录到达后攻城。046 又猜三天参照其他地区计时。 |
| [单日极限不能连续外推](README.md#单日极限不能连续外推) | [`Marches.burst`](../Zhebang/Marches.lean#L45) | [`Marches.notSustained`](../Zhebang/Marches.lean#L47) | 折棒拿虎豹骑作对照，反对将单日三百里直接翻倍或乘三。只证明外推需要额外前提。 |
| [孙策奔袭不耗马，战马自己攻城](README.md#孙策奔袭不耗马战马自己攻城) | [`Marches.losses`](../Zhebang/Marches.lean#L51) | [`Marches.horseLoss`](../Zhebang/Marches.lean#L53) | 按折棒的玩笑，把四百余匹战马损失分配给攻城阶段。原片没有交代分阶段损失。 |
| [吴军奔袭百里只算热身](README.md#吴军奔袭百里只算热身) | [`Marches.warmup`](../Zhebang/Marches.lean#L58) | [`Marches.freshAtHundred`](../Zhebang/Marches.lean#L60) | 只取这次百里奔袭后毫无倦意，不外推疲劳极限。 |
| [日行一百五十里是龟速](README.md#日行一百五十里是龟速) | [`Marches.orderedLi`](../Zhebang/Marches.lean#L63) | [`Marches.halfBase`](../Zhebang/Marches.lean#L65) | 军令为每日一百五十里，是折棒三百里基础速度的一半。没有行军完成记录。 |
| [袁绍大军两个时辰行军百里](README.md#袁绍大军两个时辰行军百里) | [`Marches.column`](../Zhebang/Marches.lean#L68) | [`Marches.roundedRate`](../Zhebang/Marches.lean#L70) | 折棒用先后军间隔近百里估算先头部队行程。取整示例为每时辰五十里，不作为全军统一日速。 |
| [官渡之后曹军骑兵被削速](README.md#官渡之后曹军骑兵被削速) | [`Marches.laterCavalry`](../Zhebang/Marches.lean#L75) | [`Marches.belowEarly`](../Zhebang/Marches.lean#L77) | 折棒用三百六十五里跑三四天对比早期日行五百里。荀彧原话是三日内追上，不能直接等同于跑完全程。 |
| [西凉汗血马日行八百与赤兔日行千里](README.md#西凉汗血马日行八百与赤兔日行千里) | [`Marches.rangeLi`](../Zhebang/Marches.lean#L87) | [`Marches.redFurther`](../Zhebang/Marches.lean#L91) | 分别取两匹马的单日说法。抵达国道传送点是另一层猜想，不能直接推算携刘琦返程的速度。 |
| [关平星夜两日八百多里](README.md#关平星夜两日八百多里) | [`Marches.guanPing`](../Zhebang/Marches.lean#L94) | [`Marches.aboveFourHundred`](../Zhebang/Marches.lean#L96) | 总量折合日均超过四百里，未要求每天都超过四百。 |
| [赵云援军星夜步骑同速](README.md#赵云援军星夜步骑同速) | [`Marches.nightParity`](../Zhebang/Marches.lean#L101) | [`Marches.sameNightRange`](../Zhebang/Marches.lean#L103) | 仅按折棒反问假设赵云带来的步骑夜间同速。后续驰援猇亭的命令只点战骑。 |
| [关羽出麦城星夜近二百里](README.md#关羽出麦城星夜近二百里) | [`Marches.maicheng`](../Zhebang/Marches.lean#L107) | [`Marches.shortOfTwoHundred`](../Zhebang/Marches.lean#L109) | 保留“快二百里”的上界，折棒口头取整为二百里。未给出整夜或整日的持续时间。 |
| [祁山大营至上方谷往返四个时辰](README.md#祁山大营至上方谷往返四个时辰) | [`Marches.roundHours`](../Zhebang/Marches.lean#L112) | [`Marches.valleyRoundTrip`](../Zhebang/Marches.lean#L114) | 仅按折棒的条件句计算，若单程两个时辰，往返不计停留为八小时。原片说两个时辰内到不了。 |
| [江东时间线整体后移](README.md#江东时间线整体后移) | [`Echoes.early`](../Zhebang/Echoes.lean#L6) | [`Echoes.calibration`](../Zhebang/Echoes.lean#L10) | 八九年、十年、七八年分期登记。以208年约当200年校准，取八年符合两组区间。 |
| [天意截断时间长河](README.md#天意截断时间长河) | [`Scenes.sourceTime`](../Zhebang/Scenes.lean#L61) | [`Scenes.jump`](../Zhebang/Scenes.lean#L62) | 折棒用裁掉七擒孟获所在的几年解释伐吴失败后曹丕下线。没有指定删去多少年。 |
| [卧龙出山到夷陵蜀汉正好二十年](README.md#卧龙出山到夷陵蜀汉正好二十年) | [`Timelines.wolong`](../Zhebang/Timelines.lean#L6) | [`Timelines.wolongGap`](../Zhebang/Timelines.lean#L7) | 原片说二十几年，折棒取正好二十年，与他按208至222年算的十四年对照。 |
| [按成都时间北伐十年](README.md#按成都时间北伐十年) | [`Timelines.north`](../Zhebang/Timelines.lean#L12) | [`Timelines.northGap`](../Zhebang/Timelines.lean#L13) | 十年按成都时间结算，六年是折棒从228年算至诸葛亮去世的上限。 |
| [孙乾追随二十三年与三十五年](README.md#孙乾追随二十三年与三十五年) | [`Timelines.service`](../Zhebang/Timelines.lean#L18) | [`Timelines.serviceGap`](../Zhebang/Timelines.lean#L19) | 仅采用孙乾自报的中平三年起点，折棒将差额归于流速。 |
| [长沙多耽误一天就到三十日之限](README.md#长沙多耽误一天就到三十日之限) | [`Timelines.changsha`](../Zhebang/Timelines.lean#L25) | [`Timelines.deadlineContext`](../Zhebang/Timelines.lean#L27) | 期限将尽和几天跨年的猜想分开记录，不能据此断言一天等于三十天。 |
| [陈宫浪迹四方至多一个月](README.md#陈宫浪迹四方至多一个月) | [`Timelines.wander`](../Zhebang/Timelines.lean#L32) | [`Timelines.withinMonth`](../Zhebang/Timelines.lean#L33) | 陈宫自称数月，折棒按剧情先后给出一个月的上限。 |
| [曹操不到三天抵徐州瞬移回兖州](README.md#曹操不到三天抵徐州瞬移回兖州) | [`Timelines.xuzhou`](../Zhebang/Timelines.lean#L36) | [`Timelines.returnAndBattle`](../Zhebang/Timelines.lean#L37) | 只记录去程、回程及半日击败吕布，不合计未交代的停留时间。 |
| [袁术估庐江八百里往返至少二十天](README.md#袁术估庐江八百里往返至少二十天) | [`Timelines.lujiang`](../Zhebang/Timelines.lean#L42) | [`Timelines.equalLegs`](../Zhebang/Timelines.lean#L43) | 往返下界来自袁术，折棒按等时单程折算十天。 |
| [西川至许昌十日与月余两版](README.md#西川至许昌十日与月余两版) | [`Timelines.xuchang`](../Zhebang/Timelines.lean#L48) | [`Timelines.revisedAtLeastMonth`](../Zhebang/Timelines.lean#L49) | 十日来自折棒复看首播版，月余来自现版台词。两者都是预估。 |
| [葭萌关到汉中首次传信两天往返](README.md#葭萌关到汉中首次传信两天往返) | [`Timelines.dispatch`](../Zhebang/Timelines.lean#L52) | [`Timelines.mailLegs`](../Zhebang/Timelines.lean#L53) | 首次通信给的是来回总时间，单程一天须另假定两段等时。 |
| [刘备入川两年或在打张鲁](README.md#刘备入川两年或在打张鲁) | [`Timelines.zhang`](../Zhebang/Timelines.lean#L58) | [`Timelines.assumedYears`](../Zhebang/Timelines.lean#L59) | 受邀入川已有两年是台词，整段都在打张鲁仅为猜测。 |
| [刘备入吴几天诸葛亮老了五六年](README.md#刘备入吴几天诸葛亮老了五六年) | [`Timelines.ageing`](../Zhebang/Timelines.lean#L62) | [`Timelines.possibleYears`](../Zhebang/Timelines.lean#L63) | 五六年是折棒看两鬓变化提出的疑问，不能认作确切年龄。 |
| [徐州打好几天外界可能只过两分钟](README.md#徐州打好几天外界可能只过两分钟) | [`ClockCases.duel`](../Zhebang/ClockCases.lean#L5) | [`ClockCases.moreInside`](../Zhebang/ClockCases.lean#L6) | 为解释袁绍来不及攻许昌而作的猜测。好几天只取至少两天，不与城内慢钟合并。 |
| [袁绍军二百五十里不到一天](README.md#袁绍军二百五十里不到一天) | [`ClockCases.approach`](../Zhebang/ClockCases.lean#L11) | [`ClockCases.withinDay`](../Zhebang/ClockCases.lean#L12) | 按折棒估计的行程上界登记，未断言袁军已抵达。 |
| [周瑜攻南郡月余已满三十天](README.md#周瑜攻南郡月余已满三十天) | [`ClockCases.nanjun`](../Zhebang/ClockCases.lean#L15) | [`ClockCases.noRemainder`](../Zhebang/ClockCases.lean#L16) | 折棒仅在周瑜承诺的期限内把月余判作至少三十天。 |
| [鲁肃说赤壁过去半年还差一两个月](README.md#鲁肃说赤壁过去半年还差一两个月) | [`ClockCases.chibi`](../Zhebang/ClockCases.lean#L19) | [`ClockCases.fourOrFive`](../Zhebang/ClockCases.lean#L21) | 半年是鲁肃的说法，差一两月是折棒估计，流速差仅是可能解释。 |
| [曹操陈宫同行也有时差吗](README.md#曹操陈宫同行也有时差吗) | [`ClockCases.escape`](../Zhebang/ClockCases.lean#L27) | [`ClockCases.distinctCounts`](../Zhebang/ClockCases.lean#L28) | 两天两夜没吃饭与昨天相救的计数不同。折棒也提到可能早一天没吃，不能确定二人时钟不同。 |
