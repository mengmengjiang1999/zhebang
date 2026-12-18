# 剧情观测库

310 条观测 · 关联 189/189 条原理论 · [按七类查阅](categories.md) · [Lean 模型](model.md) · [按期回查](scenes.md) · [逐行反查](sources.tsv) · [数据表](events.tsv)

先读剧情，再点「折棒原话」看解释。观测编号按期号与字幕起始行编排，同一事件可以关联多条理论。期号是解说期数，时间是视频位置。

「台词」记录白字中的说法，人物可能误判。「画面」据折棒描述的镜头整理，未逐帧核验。「转述」依据蓝字回顾，可能跨期。观测均为整理者摘述，原文以双轨字幕和视频为准。

逐行反查表包含选段的完整上下文，邻近台词不一定支持该理论。按期号和字幕行定位，用观测编号在场景页搜索。维护时修改 events.tsv，行号包含表头。运行 python3 scripts/observations.py 和 python3 scripts/originals.py 刷新索引，追加 --check 可检查一致性。更新字幕子模块时须复核行号。用 details.tsv 维护细项，最后运行 python3 scripts/observation_models.py。

## 时空与地理

### 小沛环徐州运动

[折棒原话](../theories/README.md#小沛环徐州运动) · [`World.Laws`](../Zhebang/World.lean#L25)

- [obs-043-190](scenes.md#obs-043-190)　说到去看守徐州的北大门，折棒指出此行去的是小沛。
- [obs-043-196](scenes.md#obs-043-196)　陈宫让曹豹打开南城门。小沛在南边是折棒据进城方向提出的反问。
- [obs-052-218](scenes.md#obs-052-218)　吕布从徐州打小沛时下令到南关集结。折棒回顾此前两次相反的方向线索。
- [obs-044-8](scenes.md#obs-044-8)　折棒回顾刘备回徐州后与吕布商定暂住小沛，随即列出东、西、南、北。这里是回顾，不能当成四次独立方位记录。

### 时间流速不同

[折棒原话](../theories/README.md#时间流速不同) · [`Atlas.Periods`](../Zhebang/Atlas.lean#L23)

- [obs-046-75](scenes.md#obs-046-75)　孙策对周瑜说这是十年来最高兴的一天。把十年从孙坚之死算起是折棒的读法。
- [obs-171-153](scenes.md#obs-171-153)　鲁肃说借地之约在两年前，折棒按甘夫人去世、赴吴娶亲的顺序回顾，称刘备在东吴只待了半年。
- [obs-059-406](scenes.md#obs-059-406)　徐州百姓回忆刘备担任徐州牧的九个月最太平，折棒对照陶谦死后的剧情，追问九个月从哪里算起。
- [obs-034-282](scenes.md#obs-034-282)　刘备等人在商议吕布来投，外头的人说已等两个时辰。
- [obs-045-135](scenes.md#obs-045-135)　孙策称三天内纵横八百里，陆康来不及设防就被攻下城池。

### 隔江两岸的时间流速

[折棒原话](../theories/README.md#隔江两岸的时间流速) · [`Atlas.Shores`](../Zhebang/Atlas.lean#L34)

- [obs-123-222](scenes.md#obs-123-222)　折棒把江东的春水泛滥与曹操一侧的十一月隆冬并列。
- [obs-123-235](scenes.md#obs-123-235)　折棒回述周瑜吐血倒地，醒后感叹人算不如天算。两岸时间被同步是他对这段反应的解释。

### 新三国道与传送门

[折棒原话](../theories/README.md#新三国道与传送门) · [`Atlas.Roads`](../Zhebang/Atlas.lean#L45)

- [obs-127-186](scenes.md#obs-127-186)　剧中介绍华容道崎岖却近五十里，折棒认出镜头里又是那条大路，追问为何能把曹操赶往东吴。
- [obs-191-202](scenes.md#obs-191-202)　张松在路上提到刘备，庞统等人突然出现在谈话现场。
- [obs-108-54](scenes.md#obs-108-54)　折棒回顾追献帝时日行五百里的部队，特意说明并非虎豹骑，又提到从徐州赶回兖州的旧例。
- [obs-231-244](scenes.md#obs-231-244)　诸葛亮说由荆州起兵，南征北伐，车船步马皆可日行百里。台词没有说是额外增加百里。
- [obs-033-427](scenes.md#obs-033-427)　报信说曹操半日大败吕布，折棒把返回兖州的行程与半日收复兖州分开谈。

### 西凉的传送门技术

[折棒原话](../theories/README.md#西凉的传送门技术) · [`Atlas.Leads`](../Zhebang/Atlas.lean#L56)

- [obs-181-233](scenes.md#obs-181-233)　马腾之子提出趁南下先取长安再占许昌。折棒又提起马腾从西凉赶到陈留会盟。
- [obs-182-256](scenes.md#obs-182-256)　镜头已到曹丕出城三十里迎接马腾，折棒追问马腾如何到得这么快。
- [obs-048-284](scenes.md#obs-048-284)　诏书要求各方出兵助讨袁术，名单里有马腾，折棒追问马腾怎样从西凉赶来。
- [obs-131-246](scenes.md#obs-131-246)　折棒区分进攻许昌与星夜突袭许昌，追问马腾韩遂如何一夜走完西凉到许昌的路并绕过沿途关卡。

### 荆州核心传送门

[折棒原话](../theories/README.md#荆州核心传送门) · [`Network.Charter`](../Zhebang/Network.lean#L19)

- [obs-231-244](scenes.md#obs-231-244)　诸葛亮说由荆州起兵，南征北伐，车船步马皆可日行百里。台词没有说是额外增加百里。

### 街亭传送枢纽

[折棒原话](../theories/README.md#街亭传送枢纽) · [`Network.Reach`](../Zhebang/Network.lean#L16)

- [obs-262-450](scenes.md#obs-262-450)　折棒回顾诸葛亮已推进至长安附近，还约孟达取洛阳，此时却又要回头守街亭。

### 传送门与板块漂移

[折棒原话](../theories/README.md#传送门与板块漂移) · [`SpaceTime.Drift`](../Zhebang/SpaceTime.lean#L71)

- [obs-re08-489](scenes.md#obs-re08-489)　关羽出城斩华雄，折棒读出城门上的地名是当阳。

### 祁山、五丈原、陈仓贴在一起

[折棒原话](../theories/README.md#祁山五丈原陈仓贴在一起) · [`Readings.Cluster`](../Zhebang/Readings.lean#L66)

- [obs-287-74](scenes.md#obs-287-74)　折棒把部队所在位置认作五丈原附近，随后复述司马懿沿渭水向祁山进军的命令。

### 渭水特殊领域

[折棒原话](../theories/README.md#渭水特殊领域) · [`SpaceTime.Wei`](../Zhebang/SpaceTime.lean#L62)

- [obs-259-503](scenes.md#obs-259-503)　姜维与诸葛亮讨论渡河进攻时曹真可能趁半渡袭击。
- [obs-259-516](scenes.md#obs-259-516)　回看诸葛亮骂王朗的场面，折棒指出两军之间看不到刚才讨论的河。

### 长乐宫连锁酒店

[折棒原话](../theories/README.md#长乐宫连锁酒店) · [`Atlas.InCapital`](../Zhebang/Atlas.lean#L70)

- [obs-re01-473](scenes.md#obs-re01-473)　曹操说可取董卓首级，悬在长乐宫门。
- [obs-208-99](scenes.md#obs-208-99)　说到邺城漳水与铜雀台，折棒回顾曹操上回出场和长乐宫所在的许都。

### 香炉定律

[折棒原话](../theories/README.md#香炉定律) · [`Atlas.candidate`](../Zhebang/Atlas.lean#L79)

- [obs-054-54](scenes.md#obs-054-54)　吕布案上有香炉，折棒据此认出公孙瓒大营的陈设，还指出木地板、烛台和拍摄角度。

### 随身携带的制式大营

[折棒原话](../theories/README.md#随身携带的制式大营) · [`Atlas.pitch`](../Zhebang/Atlas.lean#L86)

- [obs-070-36](scenes.md#obs-070-36)　折棒指出同一个营寨远景已多次用来交代不同军队驻地。

### 异次元空间船

[折棒原话](../theories/README.md#异次元空间船) · [`Atlas.liuVoyage`](../Zhebang/Atlas.lean#L101)

- [obs-158-207](scenes.md#obs-158-207)　刘备赴吴的镜头里折棒只数到一艘三桅快船，船上却要装五百士卒和大批聘礼。
- [obs-159-7](scenes.md#obs-159-7)　折棒回顾刘备乘船赴江东，赵云带五百甲士在庐江镇置办聘礼，呼应上一期的船舱容量问题。

### 异次元空间与不可选中

[折棒原话](../theories/README.md#异次元空间与不可选中) · [`Scenes.selectable`](../Zhebang/Scenes.lean#L72)

- [obs-200-240](scenes.md#obs-200-240)　魏延自述一直跟在庞统身边，折棒追问万箭齐发时他如何躲过。
- [obs-200-368](scenes.md#obs-200-368)　刘备告诉将士前部遇袭、军师被射杀，号召为军师报仇。魏延如何幸免另见本期较早的追问。

## 曹氏兵法与胜负

### 曹氏十六字兵法（ELO机制）

[折棒原话](../theories/README.md#曹氏十六字兵法elo机制) · [`Doctrine.Sixteen`](../Zhebang/Doctrine.lean#L12)

- [obs-066-82](scenes.md#obs-066-82)　曹操问曹丕是否研习兵书，提醒他兵法变化无常，不能被兵法束缚。
- [obs-087-79](scenes.md#obs-087-79)　曹操打了胜仗却顾虑重重，折棒追问他为何反而怕输。
- [obs-283-254](scenes.md#obs-283-254)　诸葛亮说兵法在道不在术，折棒借这段话重提十六字。

### 哀兵的伤亡人数判定

[折棒原话](../theories/README.md#哀兵的伤亡人数判定) · [`Readings.CountOnly`](../Zhebang/Readings.lean#L14)

- [obs-071-96](scenes.md#obs-071-96)　曹操说连日攻城用的多是弱旅，精锐没动，宁可给刘备留下几千具弱旅的尸首。
- [obs-071-135](scenes.md#obs-071-135)　折棒提到曹操在城下折损数千人，刘备看到城下尸首。按人数计算是解说给出的解释。

### 曹操的垫子战术

[折棒原话](../theories/README.md#曹操的垫子战术) · [`Doctrine.Cushion`](../Zhebang/Doctrine.lean#L27)

- [obs-071-96](scenes.md#obs-071-96)　曹操说连日攻城用的多是弱旅，精锐没动，宁可给刘备留下几千具弱旅的尸首。
- [obs-140-421](scenes.md#obs-140-421)　折棒把剧中曹仁救牛金的安排与冲阵救人的旧故事对照，认为剧里顺序反了，拿曹操作比。

### 陆逊延迟结算哀兵

[折棒原话](../theories/README.md#陆逊延迟结算哀兵) · [`Doctrine.release`](../Zhebang/Doctrine.lean#L47)

- [obs-247-290](scenes.md#obs-247-290)　司马懿回顾陆逊数月屡败、继而坚守，等待刘备师老兵疲再出击。

### 汉中禁魔领域

[折棒原话](../theories/README.md#汉中禁魔领域) · [`Doctrine.homeSelectable`](../Zhebang/Doctrine.lean#L57)

- [obs-213-157](scenes.md#obs-213-157)　曹操头风发作时赵云直冲而来，折棒指出曹军倾巢出战后中军反倒薄弱。
- [obs-269-316](scenes.md#obs-269-316)　蜀军诈降胜过曹真，又撤进汉中埋伏追兵，诸葛亮另拨五万兵取陈仓。
- [obs-214-8](scenes.md#obs-214-8)　有人说魏王把所有将军都派上了战场，随后又说曹军锐气已尽。折棒回顾曹操在汉中的败仗。

### 汉中胜负规则

[折棒原话](../theories/README.md#汉中胜负规则) · [`Regions.Hanzhong`](../Zhebang/Regions.lean#L9)

- [obs-269-316](scenes.md#obs-269-316)　蜀军诈降胜过曹真，又撤进汉中埋伏追兵，诸葛亮另拨五万兵取陈仓。

### 事不过三

[折棒原话](../theories/README.md#事不过三) · [`Doctrine.dayOrAttempt`](../Zhebang/Doctrine.lean#L73)

- [obs-134-70](scenes.md#obs-134-70)　曹操头两天都没回来，剧中据此判断第三天该回来，折棒质疑这个推法。
- [obs-218-224](scenes.md#obs-218-224)　军士报告三次攻入寨门，都被荆州军反攻下来。
- [obs-257-139](scenes.md#obs-257-139)　折棒说七擒孟获在剧中只出现于台词，未见七次擒获的过程。

### 中军大寨与败阵判定

[折棒原话](../theories/README.md#中军大寨与败阵判定) · [`Settlement.Judge`](../Zhebang/Settlement.lean#L42)

- [obs-283-567](scenes.md#obs-283-567)　军报称魏延万骑已到、魏军溃败。折棒提到此前已报大寨被破，但画面里看不出来。

### 日行三百里与荆州加成

[折棒原话](../theories/README.md#日行三百里与荆州加成) · [`Pace.baseline`](../Zhebang/Pace.lean#L7)

- [obs-231-244](scenes.md#obs-231-244)　诸葛亮说由荆州起兵，南征北伐，车船步马皆可日行百里。台词没有说是额外增加百里。
- [obs-131-342](scenes.md#obs-131-342)　军情中特别提到马腾所部日行三百里，未称所有部队都能达到这个速度。

### 曹操普通部队日行五百里

[折棒原话](../theories/README.md#曹操普通部队日行五百里) · [`Pace.caoOrdinary`](../Zhebang/Pace.lean#L21)

- [obs-108-54](scenes.md#obs-108-54)　折棒回顾追献帝时日行五百里的部队，特意说明并非虎豹骑，又提到从徐州赶回兖州的旧例。
- [obs-108-46](scenes.md#obs-108-46)　刘备一行昨日走二十八里，今日十余里，估计曹军两日便能赶上。折棒由此对比早期追击速度。
- [obs-037-27](scenes.md#obs-037-27)　登上芒砀山时有人报出一天一夜走了五百多里。是否普通部队另见第 108 期回顾。

### 星夜赶路加成

[折棒原话](../theories/README.md#星夜赶路加成) · [`Pace.baseline`](../Zhebang/Pace.lean#L7)

- [obs-153-527](scenes.md#obs-153-527)　鲁肃见明月当头，要马上渡江，说明天便可进荆州城，谢绝留宿。
- [obs-186-352](scenes.md#obs-186-352)　曹操命各部星夜渡渭河，到河北扎营迎敌。
- [obs-131-246](scenes.md#obs-131-246)　折棒区分进攻许昌与星夜突袭许昌，追问马腾韩遂如何一夜走完西凉到许昌的路并绕过沿途关卡。

### 星夜不能处决

[折棒原话](../theories/README.md#星夜不能处决) · [`Narrative.Night`](../Zhebang/Narrative.lean#L69)

- [obs-068-41](scenes.md#obs-068-41)　董承下令先锁起来，天明处死。折棒随即交代下人逃走。

### 伏兵无视距离

[折棒原话](../theories/README.md#伏兵无视距离) · [`Doctrine.sceneChange`](../Zhebang/Doctrine.lean#L80)

- [obs-272-35](scenes.md#obs-272-35)　姜维受命带弓弩手伏击张郃，镜头转到险地，折棒追问姜维怎么先到了。

### 野生中立伏兵不下山

[折棒原话](../theories/README.md#野生中立伏兵不下山) · [`Claims.Wild`](../Zhebang/Claims.lean#L60)

- [obs-275-172](scenes.md#obs-275-172)　伏兵的喊声把人吓到落马，但折棒说喊了很久也没见人冲下山。
- [obs-287-247](scenes.md#obs-287-247)　折棒再次指出山上伏兵只喊杀，没有下山。

### 荆益连携与无尽资源

[折棒原话](../theories/README.md#荆益连携与无尽资源) · [`Discoveries.Geography`](../Zhebang/Discoveries.lean#L14)

- [obs-231-226](scenes.md#obs-231-226)　失去荆州后，诸葛亮说那里物产丰盛，足养五十万兵。
- [obs-210-503](scenes.md#obs-210-503)　谈到益州粮械取用不尽，紧接着报出兵马不下百万。

### 诸葛亮的人体炼成术

[折棒原话](../theories/README.md#诸葛亮的人体炼成术) · [`Conversion.CanMake`](../Zhebang/Conversion.lean#L51)

- [obs-210-503](scenes.md#obs-210-503)　谈到益州粮械取用不尽，紧接着报出兵马不下百万。
- [obs-211-78](scenes.md#obs-211-78)　司马懿建议联合孙权攻荆襄、事后平分。折棒指出汉中之战尚未开打，曹营已经在考虑联吴。

### 陆逊的火无敌光环

[折棒原话](../theories/README.md#陆逊的火无敌光环) · [`Regions.Fire`](../Zhebang/Regions.lean#L62)

- [obs-248-355](scenes.md#obs-248-355)　火雨中吴军将领仍带队冲向刘备中军帐，折棒注意到着火的马。

### 长安洛阳联动

[折棒原话](../theories/README.md#长安洛阳联动) · [`Claims.Twin`](../Zhebang/Claims.lean#L56)

- [obs-260-345](scenes.md#obs-260-345)　诸葛亮给孟达指定出兵日期，折棒指出双方约在同一天分别攻打洛阳和长安。

## 人物与化身

### 人均分身术

[折棒原话](../theories/README.md#人均分身术) · [`Ensemble.CanSplit`](../Zhebang/Ensemble.lean#L12)

- [obs-005-10](scenes.md#obs-005-10)　陈宫说袁绍已在平阳起兵，折棒问渤海太守为何去平阳起兵。两地同时起兵并非台词明说。
- [obs-005-23](scenes.md#obs-005-23)　折棒指出曹操还未抵达就已有十八路诸侯，随即把渤海、平阳两个地名与人数问题放在一起。

### 标袁绍和界袁绍

[折棒原话](../theories/README.md#标袁绍和界袁绍) · [`Ensemble.edition`](../Zhebang/Ensemble.lean#L26)

- [obs-005-10](scenes.md#obs-005-10)　陈宫说袁绍已在平阳起兵，折棒问渤海太守为何去平阳起兵。两地同时起兵并非台词明说。
- [obs-005-23](scenes.md#obs-005-23)　折棒指出曹操还未抵达就已有十八路诸侯，随即把渤海、平阳两个地名与人数问题放在一起。

### 孙坚的降智光环

[折棒原话](../theories/README.md#孙坚的降智光环) · [`Ensemble.SunField`](../Zhebang/Ensemble.lean#L35)

- [obs-018-185](scenes.md#obs-018-185)　孙坚带兵会刘表，开口便问是否来取首级，折棒却看到两人都在笑。
- [obs-018-192](scenes.md#obs-018-192)　孙坚在马上直呼刘表，下马后双方忽然互相行礼寒暄。

### 貂蝉瞬移

[折棒原话](../theories/README.md#貂蝉瞬移) · [`Ensemble.Jump`](../Zhebang/Ensemble.lean#L49)

- [obs-054-350](scenes.md#obs-054-350)　折棒回顾吕布把一家老小留在徐州，镜头里貂蝉却在下邳，也提出她可能随军出征。
- [obs-057-187](scenes.md#obs-057-187)　吕布临死前貂蝉要随他赴死，折棒讨论她还能否离开，再提徐州和下邳的行踪。

### 荀彧忠臣反贼横跳

[折棒原话](../theories/README.md#荀彧忠臣反贼横跳) · [`Cast.replay`](../Zhebang/Cast.lean#L39)

- [obs-037-7](scenes.md#obs-037-7)　献帝东归后，曹操与荀彧谈到把天子接到自己地盘、挟天子以令诸侯。
- [obs-037-101](scenes.md#obs-037-101)　曹操刚说天子非我莫属，听到追问又改口说救驾非我不可。折棒把改口与荀彧的反应联系起来。
- [obs-060-440](scenes.md#obs-060-440)　代天子射箭后众人高呼万岁，镜头给到荀彧，折棒注意到他突然变了脸色。
- [obs-209-8](scenes.md#obs-209-8)　荀彧在朝堂斥责汉臣失节，又在白马门拦下奉魏王之命赴会的曹植。

### 袁绍采纳最后一个意见

[折棒原话](../theories/README.md#袁绍采纳最后一个意见) · [`Claims.yuan`](../Zhebang/Claims.lean#L28)

- [obs-076-18](scenes.md#obs-076-18)　许攸安排刘备最后进言。刘备说自己若有袁绍三分之一的兵早已进军，袁绍随即说田丰误我，决定出兵。

### 糜芳自动跟随

[折棒原话](../theories/README.md#糜芳自动跟随) · [`Claims.Follow`](../Zhebang/Claims.lean#L37)

- [obs-075-71](scenes.md#obs-075-71)　折棒回顾刘备独自跑到山崖上，被许攸带去投袁绍。这时糜芳又在身边，中间如何会合没有交代。
- [obs-076-2](scenes.md#obs-076-2)　糜芳跟在刘备身边，问袁绍是否已经有逐客之意。

### 孙乾跨阵营打工

[折棒原话](../theories/README.md#孙乾跨阵营打工) · [`Casting.credits`](../Zhebang/Casting.lean#L23)

- [obs-043-157](scenes.md#obs-043-157)　关羽的配乐响起，折棒却认出镜头中代演关羽的人是他称作孙乾的熟面孔。
- [obs-057-223](scenes.md#obs-057-223)　下令弓箭手准备时，折棒在曹操一侧认出了孙乾，并注意到这身官服。
- [obs-066-213](scenes.md#obs-066-213)　折棒回顾刘备离许昌前，向曹操报告袁术要把玉玺给袁绍的士兵，称其为孙乾兵。
- [obs-090-228](scenes.md#obs-090-228)　孙乾替刘备游说，借对方同为皇亲追问他是否认同匡扶汉室。这里是使者本职。
- [obs-114-145](scenes.md#obs-114-145)　舌战群儒时，折棒在江东一方的薛综身上认出了孙乾。
- [obs-151-96](scenes.md#obs-151-96)　黄忠喊魏延回来，折棒指出近景是黄忠，远景换成了孙乾。
- [obs-162-185](scenes.md#obs-162-185)　甘露寺中赵云拔刀，折棒依次指出刘备身旁的简雍、孙乾单人镜头和赵云身后吴军中的同一张脸。
- [obs-263-55](scenes.md#obs-263-55)　魏延领命离去，折棒把离场镜头里的身影认作孙乾，并回顾关羽和黄忠两次替演。

### 唐小虎转正与兼职

[折棒原话](../theories/README.md#唐小虎转正与兼职) · [`Casting.tangLater`](../Zhebang/Casting.lean#L57)

- [obs-094-368](scenes.md#obs-094-368)　刘备冲出客馆后，折棒区分了向蔡瑁汇报的传令兵和随后出镜的唐小虎。
- [obs-095-148](scenes.md#obs-095-148)　折棒说前两天还在客馆当馆主的熟面孔，这回又成了荆州官员。
- [obs-153-162](scenes.md#obs-153-162)　来人被叫作蒋钦，还被问为何没在巴陵统军。折棒认出唐小虎，特意强调这次角色有名有姓。
- [obs-162-212](scenes.md#obs-162-212)　甘露寺门口，折棒指出孙乾身后还站着唐小虎。
- [obs-169-174](scenes.md#obs-169-174)　众人追到船边喊停，诸葛亮叫船家解缆，折棒又在这段镜头中认出唐小虎。
- [obs-206-131](scenes.md#obs-206-131)　有人提醒大都督小心，折棒认出龙套哥与唐小虎，并提起后者在江东已有蒋钦一角。
- [obs-214-289](scenes.md#obs-214-289)　关平、廖化奉命为先锋，折棒称这是唐小虎第二次演有名有姓的将领，没有在此句点明是哪一位。
- [obs-254-446](scenes.md#obs-254-446)　回顾邓芝出使后的张温、秦宓辩论，折棒把秦宓的扮相也归到唐小虎名下。

### 文关羽孙乾、武关羽周仓

[折棒原话](../theories/README.md#文关羽孙乾武关羽周仓) · [`ThreeGuan.Law`](../Zhebang/ThreeGuan.lean#L40)

- [obs-043-157](scenes.md#obs-043-157)　关羽的配乐响起，折棒却认出镜头中代演关羽的人是他称作孙乾的熟面孔。
- [obs-049-473](scenes.md#obs-049-473)　折棒说这一镜的关羽替身不像常见的孙乾，试探着问是不是周仓。
- [obs-080-168](scenes.md#obs-080-168)　周仓见到关羽说终于亲眼见到将军，还说当年跟张角征战时就听过他的威名。
- [obs-219-140](scenes.md#obs-219-140)　追兵喊着别放走关羽，场上又有人喊周仓快撤。折棒在这段打戏里专门评价周仓的武力。
- [obs-221-177](scenes.md#obs-221-177)　关羽离开前出现多臂重影般的动作，折棒用千手观音形容这一幕。

### 关羽的其他化身

[折棒原话](../theories/README.md#关羽的其他化身) · [`Ensemble.Other`](../Zhebang/Ensemble.lean#L92)

- [obs-049-473](scenes.md#obs-049-473)　折棒说这一镜的关羽替身不像常见的孙乾，试探着问是不是周仓。
- [obs-re07-331](scenes.md#obs-re07-331)　刘备骑马进城时，折棒停在其中一帧，认为画面里的关羽既不像孙乾也不像周仓。

### 孙乾周仓替关羽折寿

[折棒原话](../theories/README.md#孙乾周仓替关羽折寿) · [`ThreeGuan.cost`](../Zhebang/ThreeGuan.lean#L55)

- [obs-219-298](scenes.md#obs-219-298)　前一个镜头关羽看起来与三十年前相仿，转过镜头眉毛胡子就全白了。镜头没有交代谁替他折寿。

### 黄忠的被动技能

[折棒原话](../theories/README.md#黄忠的被动技能) · [`Characters.Triggers`](../Zhebang/Characters.lean#L67)

- [obs-151-134](scenes.md#obs-151-134)　魏延请黄忠带头开城迎刘备，黄忠先笑，随即斥责对方背主求荣。

### 鲁肃的老实人光环

[折棒原话](../theories/README.md#鲁肃的老实人光环) · [`Ensemble.SuField`](../Zhebang/Ensemble.lean#L114)

- [obs-115-120](scenes.md#obs-115-120)　诸葛亮先喊冤，鲁肃问他是否真不知大小乔各是谁的夫人，他直接承认自己知道。

### 曹操能闻出情报真假

[折棒原话](../theories/README.md#曹操能闻出情报真假) · [`Scenes.Reads`](../Zhebang/Scenes.lean#L49)

- [obs-131-158](scenes.md#obs-131-158)　折棒连放曹操对许攸说能闻出真假和另一次说隔着三百里也能闻出来的两段台词。
- [obs-088-528](scenes.md#obs-088-528)　许攸问若乌巢有伏兵怎么办，曹操答自己不是袁绍，真假闻得出来。
- [obs-131-145](scenes.md#obs-131-145)　曹仁说刘备孙权两营暂无动静，曹操却说隔着三百里都能闻出味来。

### 许攸的顺风耳

[折棒原话](../theories/README.md#许攸的顺风耳) · [`Ensemble.audible`](../Zhebang/Ensemble.lean#L125)

- [obs-082-319](scenes.md#obs-082-319)　屋内吟诗，许攸人还没进门就接话称赞押韵。折棒说类似场面已见过至少四次。

### 江东之主轮班制

[折棒原话](../theories/README.md#江东之主轮班制) · [`Fate.Shifts`](../Zhebang/Fate.lean#L7)

- [obs-169-469](scenes.md#obs-169-469)　折棒按周瑜的说法回顾，刘备在江东时荆州空虚，但周瑜回建康后没有趁机进攻。
- [obs-171-11](scenes.md#obs-171-11)　孙权、周瑜和鲁肃见面，说到刘备出任荆州牧和南郡、江夏太守的人事安排。

### 孙权锁定技祸首

[折棒原话](../theories/README.md#孙权锁定技祸首) · [`Narrative.Huoshou`](../Zhebang/Narrative.lean#L6)

- [obs-255-183](scenes.md#obs-255-183)　臣子因伐蜀无功请罪，皇帝却说祸在孙权，让他不必自责。
- [obs-256-9](scenes.md#obs-256-9)　朝臣又把伐蜀无功归咎于孙权。折棒接着讲到曹丕决定发兵伐吴。

### 江东大都督的代价

[折棒原话](../theories/README.md#江东大都督的代价) · [`Fate.Laws`](../Zhebang/Fate.lean#L28)

- [obs-174-33](scenes.md#obs-174-33)　鲁肃说自己与周瑜政见不一，孙权也没料到周瑜会举荐他接任大都督。
- [obs-251-185](scenes.md#obs-251-185)　折棒复述诸葛亮谈到功高震主，接着又说东吴前几任大都督都不长寿。
- [obs-206-466](scenes.md#obs-206-466)　关羽在长沙三郡问题上松口后，现场连喊大都督，折棒指出鲁肃单刀赴会刚结束就要退场。
- [obs-208-7](scenes.md#obs-208-7)　下一段回顾把鲁肃走完单刀赴会剧情与即将下线连在一起。

### 陈宫与蛐蛐心灵相通

[折棒原话](../theories/README.md#陈宫与蛐蛐心灵相通) · [`Ensemble.Cricket`](../Zhebang/Ensemble.lean#L152)

- [obs-re04-324](scenes.md#obs-re04-324)　折棒把陈宫养蛐蛐的镜头与后来陈宫一眼看穿徐州城防虚实的情节对照。

### 半人马华雄

[折棒原话](../theories/README.md#半人马华雄) · [`Narrative.EcologyLaws`](../Zhebang/Narrative.lean#L60)

- [obs-008-277](scenes.md#obs-008-277)　关羽的刀朝马捅过去，下一个镜头倒下的却是华雄。折棒质疑两个镜头如何接上。
- [obs-re08-499](scenes.md#obs-re08-499)　二周目回到关羽出城斩华雄的段落，折棒沿用第一遍对华雄的称呼。

## 信息与世界机制

### 二人密谋触发窃听

[折棒原话](../theories/README.md#二人密谋触发窃听) · [`Discoveries.Whisper`](../Zhebang/Discoveries.lean#L53)

- [obs-155-434](scenes.md#obs-155-434)　吕先生向刘备提亲，席间插入一句茶烫。折棒指出诸葛亮此时正听着两人说话。
- [obs-247-394](scenes.md#obs-247-394)　曹丕说自己也以为刘备会赢。折棒质疑这番安慰为何传成斥责，又追问两人独处时谁能传话。
- [obs-247-449](scenes.md#obs-247-449)　折棒回看司马懿向司马昭表露痛苦的谈话，注意到当时父子二人单独议事。
- [obs-247-480](scenes.md#obs-247-480)　父子交谈期间静姝端着羹出现，司马懿夸她手艺见长。是否听见先前谈话并未明说。
- [obs-290-229](scenes.md#obs-290-229)　老太监回顾十八年前曹丕送静姝到司马懿身边，命她听其言、观其行。
- [obs-159-11](scenes.md#obs-159-11)　孙权与鲁肃谈起刘备抵达建康，折棒说吴国太听见后大怒。

### 三人会谈规避窃听

[折棒原话](../theories/README.md#三人会谈规避窃听) · [`Readings.Leak`](../Zhebang/Readings.lean#L46)

- [obs-247-394](scenes.md#obs-247-394)　曹丕说自己也以为刘备会赢。折棒质疑这番安慰为何传成斥责，又追问两人独处时谁能传话。
- [obs-247-480](scenes.md#obs-247-480)　父子交谈期间静姝端着羹出现，司马懿夸她手艺见长。是否听见先前谈话并未明说。
- [obs-247-498](scenes.md#obs-247-498)　司马懿明确告诉静姝，今后自己和昭儿说话时她不必回避。

### 天意化身参与密谋

[折棒原话](../theories/README.md#天意化身参与密谋) · [`Ensemble.mortalCount`](../Zhebang/Ensemble.lean#L182)

- [obs-re02-124](scenes.md#obs-re02-124)　宴上众人可以痛骂董卓，说到要取董卓首级却顾忌人多口杂，折棒追问多人在场时为何还怕泄密。
- [obs-re02-138](scenes.md#obs-re02-138)　折棒举司马懿与曹睿交谈为例，称老太监也在场，事后朝中却仍有传言。

### 庞统耳语负负得正

[折棒原话](../theories/README.md#庞统耳语负负得正) · [`Ensemble.overheard`](../Zhebang/Ensemble.lean#L191)

- [obs-199-138](scenes.md#obs-199-138)　庞统说张松与张肃两府斜对门，交代如何送信时改用耳语，魏延接着问张松岂不要大祸临头。

### 大庭广众密谋

[折棒原话](../theories/README.md#大庭广众密谋) · [`Fate.Channels`](../Zhebang/Fate.lean#L80)

- [obs-206-430](scenes.md#obs-206-430)　鲁肃当众解释为何要救关羽，若关羽死在江东，孙刘还会再战，最后都将被曹操吞并。旁人听不见是折棒的调侃。

### 玉玺诏令与世界公告

[折棒原话](../theories/README.md#玉玺诏令与世界公告) · [`Ensemble.Edict`](../Zhebang/Ensemble.lean#L203)

- [obs-re04-24](scenes.md#obs-re04-24)　董卓令太常用天子玉玺发诏，火速传到各郡州县，要求各地军民抓捕曹操。

### 群众附和机制

[折棒原话](../theories/README.md#群众附和机制) · [`Discoveries.Chorus`](../Zhebang/Discoveries.lean#L136)

- [obs-re08-29](scenes.md#obs-re08-29)　曹操称赞刘备能坦然说出织履贩席等经历，旁人随即接连附和孟德说得是。

### 对话无缝衔接

[折棒原话](../theories/README.md#对话无缝衔接) · [`Narrative.Seamless`](../Zhebang/Narrative.lean#L33)

- [obs-081-82](scenes.md#obs-081-82)　谈到关张为何停在古城，话音刚落到要问大哥刘备，马上就有人报刘备来访。

### 千里眼与顺风耳

[折棒原话](../theories/README.md#千里眼与顺风耳) · [`Ensemble.perceptive`](../Zhebang/Ensemble.lean#L124)

- [obs-121-221](scenes.md#obs-121-221)　雾中鼓响，有人据此猜出孔明草船借箭，折棒追问曹营到底离得有多近。
- [obs-284-178](scenes.md#obs-284-178)　说起祁山大营相距八十多里，折棒回放姜维说自己从寨楼上看见上方谷太平无事。

### 一提酒就忘事

[折棒原话](../theories/README.md#一提酒就忘事) · [`Narrative.Attention`](../Zhebang/Narrative.lean#L25)

- [obs-072-464](scenes.md#obs-072-464)　关羽问张辽是来争斗还是相助，张辽说来共谋一醉，关羽马上接话说正渴着。

### 军杖与自愈

[折棒原话](../theories/README.md#军杖与自愈) · [`Traits.Recovery`](../Zhebang/Traits.lean#L47)

- [obs-122-93](scenes.md#obs-122-93)　有人探望挨打后的黄盖，回来报告他双腿俱断。折棒提起此前也挨过军杖的曹豹。
- [obs-122-108](scenes.md#obs-122-108)　折棒回顾曹豹挨完军棍就健步如飞，对黄盖能否恢复则只作猜测。

### 女婿与奴隶契约

[折棒原话](../theories/README.md#女婿与奴隶契约) · [`Fate.Possibilities`](../Zhebang/Fate.lean#L65)

- [obs-228-403](scenes.md#obs-228-403)　谈起曹操当年的安排，答话者说父王想让天子成为曹家的女婿。
- [obs-228-411](scenes.md#obs-228-411)　折棒回放孙权的话，董卓想让自己做女婿，这样爹爹就成了董卓的奴才。

### 马的光合作用

[折棒原话](../theories/README.md#马的光合作用) · [`Ensemble.Pasture`](../Zhebang/Ensemble.lean#L162)

- [obs-034-196](scenes.md#obs-034-196)　剧中报吕布有八千铁骑，折棒又对比李傕郭汜与曹操麾下骑兵规模。马如何进食没有在这里展示。

### 虚空诸侯

[折棒原话](../theories/README.md#虚空诸侯) · [`Assembly.Meeting`](../Zhebang/Assembly.lean#L14)

- [obs-005-23](scenes.md#obs-005-23)　折棒指出曹操还未抵达就已有十八路诸侯，随即把渤海、平阳两个地名与人数问题放在一起。
- [obs-re08-255](scenes.md#obs-re08-255)　折棒数会场人头，把刘备和曹操都算进去才有十八人。他另将两人排除在十八路诸侯之外。
- [obs-re02-469](scenes.md#obs-re02-469)　董卓当着曹操的面骂袁绍，说他今天纠集了十八路诸侯起兵反自己。

## 天意与灵魂锁链

### 天意与世界收束

[折棒原话](../theories/README.md#天意与世界收束) · [`Signals.Converges`](../Zhebang/Signals.lean#L17)

- [obs-063-483](scenes.md#obs-063-483)　被问英雄为何怕打雷，刘备说迅雷乃天意，世人谁敢不畏天意。
- [obs-095-254](scenes.md#obs-095-254)　有人催刘备从偏门逃走，他却说一辈子总在逃命，问能不能不逃，随后说听天由命。
- [obs-200-169](scenes.md#obs-200-169)　庞统听说地名落凤坡，联想到自己的道号凤雏，称这里是上天赐的葬身之地，紧接着响起放箭令。

### 世界规则污染与先果后因

[折棒原话](../theories/README.md#世界规则污染与先果后因) · [`Return.render`](../Zhebang/Return.lean#L16)

- [obs-276-143](scenes.md#obs-276-143)　司马懿说八卦阵变两仪太极阵，又谈两仪生八卦和八卦生两仪。折棒注意到顺序颠倒、四象也被跳过。

### 三足支撑世界

[折棒原话](../theories/README.md#三足支撑世界) · [`Relics.Tripod`](../Zhebang/Relics.lean#L71)

- [obs-239-170](scenes.md#obs-239-170)　张昭说上降表则东吴必胜，理由是刘备称帝后三足鼎立，缺一足天下必然崩塌。

### 庞统的落凤坡节点

[折棒原话](../theories/README.md#庞统的落凤坡节点) · [`Cycles.Script`](../Zhebang/Cycles.lean#L50)

- [obs-200-169](scenes.md#obs-200-169)　庞统听说地名落凤坡，联想到自己的道号凤雏，称这里是上天赐的葬身之地，紧接着响起放箭令。
- [obs-200-179](scenes.md#obs-200-179)　先前命令是放过前哨，等刘备大队再打。折棒指出庞统走在最前却已经遭到射击。
- [obs-200-202](scenes.md#obs-200-202)　有人喊放箭，折棒回看镜头，提出张任本人可能没在场。发令者的身份未能据此确认。
- [obs-200-368](scenes.md#obs-200-368)　刘备告诉将士前部遇袭、军师被射杀，号召为军师报仇。魏延如何幸免另见本期较早的追问。

### 玉玺是天意之力的实质化

[折棒原话](../theories/README.md#玉玺是天意之力的实质化) · [`Return.Mandate`](../Zhebang/Return.lean#L46)

- [obs-re04-24](scenes.md#obs-re04-24)　董卓令太常用天子玉玺发诏，火速传到各郡州县，要求各地军民抓捕曹操。
- [obs-228-273](scenes.md#obs-228-273)　交出玉玺时，折棒对比从前的玉玺，称现在盒子的尺寸还不到原来玉玺本体的一半。

### 玉箫沟通阴阳

[折棒原话](../theories/README.md#玉箫沟通阴阳) · [`Relics.Jade`](../Zhebang/Relics.lean#L34)

- [obs-162-78](scenes.md#obs-162-78)　吴国太说每次面对江东故地吹起这支箫，就能看见孙坚和孙策。

### 天意降临与大魏合唱团

[折棒原话](../theories/README.md#天意降临与大魏合唱团) · [`Return.reversal`](../Zhebang/Return.lean#L59)

- [obs-285-13](scenes.md#obs-285-13)　上方谷火起，魏军齐唱风萧萧兮易水寒，司马懿正要自刎时下起暴雨。三件事按解说顺序记录。

### 临终感知天意

[折棒原话](../theories/README.md#临终感知天意) · [`Fate.Last`](../Zhebang/Fate.lean#L44)

- [obs-200-169](scenes.md#obs-200-169)　庞统听说地名落凤坡，联想到自己的道号凤雏，称这里是上天赐的葬身之地，紧接着响起放箭令。
- [obs-203-528](scenes.md#obs-203-528)　东城守将开门投降，刘璋听说刘备已入城，说自己不开城也会有人开城，感叹都是天意。此处是末路感言。

### 观测天意的代价

[折棒原话](../theories/README.md#观测天意的代价) · [`Providence.Costs`](../Zhebang/Providence.lean#L37)

- [obs-206-430](scenes.md#obs-206-430)　鲁肃当众解释为何要救关羽，若关羽死在江东，孙刘还会再战，最后都将被曹操吞并。旁人听不见是折棒的调侃。
- [obs-206-466](scenes.md#obs-206-466)　关羽在长沙三郡问题上松口后，现场连喊大都督，折棒指出鲁肃单刀赴会刚结束就要退场。
- [obs-208-7](scenes.md#obs-208-7)　下一段回顾把鲁肃走完单刀赴会剧情与即将下线连在一起。

### 司马懿失去护佑与衰老

[折棒原话](../theories/README.md#司马懿失去护佑与衰老) · [`Return.wearAt`](../Zhebang/Return.lean#L64)

- [obs-290-205](scenes.md#obs-290-205)　折棒比较高平陵之变前后的造型，称此前跨过二十年几乎不变，之后短短两年司马懿已明显衰老。

### 老太监与天意化身

[折棒原话](../theories/README.md#老太监与天意化身) · [`Return.Eunuch`](../Zhebang/Return.lean#L73)

- [obs-re02-138](scenes.md#obs-re02-138)　折棒举司马懿与曹睿交谈为例，称老太监也在场，事后朝中却仍有传言。
- [obs-290-195](scenes.md#obs-290-195)　静姝墓前除了司马懿还有老太监。折棒回顾此人曾为曹睿赴前线传旨，高平陵之变后仍然出场。
- [obs-290-213](scenes.md#obs-290-213)　司马懿问起当年谁送来静姝，老太监说是你的旧主，直呼曹丕的名字。
- [obs-290-229](scenes.md#obs-290-229)　老太监回顾十八年前曹丕送静姝到司马懿身边，命她听其言、观其行。

### 王允是天意傀儡

[折棒原话](../theories/README.md#王允是天意傀儡) · [`Return.wangYun`](../Zhebang/Return.lean#L77)

- [obs-re02-82](scenes.md#obs-re02-82)　曹操刚被架出宴席，王允的管家已在门口等候。折棒追问坐在主位的王允何时传的令。

### 桃园结义与灵魂锁链

[折棒原话](../theories/README.md#桃园结义与灵魂锁链) · [`Return.Peach`](../Zhebang/Return.lean#L84)

- [obs-re04-279](scenes.md#obs-re04-279)　结义报名时刘备一人念了三个名字。折棒观察关张何时张嘴，指出两人只跟着说了其中两句。
- [obs-233-398](scenes.md#obs-233-398)　折棒按死亡先后回顾，关羽死时刘备和张飞都还活着，后来张飞遇害，刘备仍在。

### 灵魂锁链与复仇

[折棒原话](../theories/README.md#灵魂锁链与复仇) · [`Return.reckoning`](../Zhebang/Return.lean#L94)

- [obs-233-398](scenes.md#obs-233-398)　折棒按死亡先后回顾，关羽死时刘备和张飞都还活着，后来张飞遇害，刘备仍在。
- [obs-233-414](scenes.md#obs-233-414)　张飞催问为何暂缓出兵，答复提到文武重臣认为国之巨贼是曹魏而非东吴。
- [obs-236-50](scenes.md#obs-236-50)　刘备哭张飞时后悔没有早些伐吴，折棒另述范疆张达因完不成任务而杀张飞。这里没有成功复仇的例子。

## 轮回与周目

### 衔尾蛇与周目重启

[折棒原话](../theories/README.md#衔尾蛇与周目重启) · [`Return.cycleStart`](../Zhebang/Return.lean#L110)

- [obs-re01-77](scenes.md#obs-re01-77)　折棒对照开头董卓拜相和结尾司马炎灭吴的镜头，指出同一画面在全剧首尾各出现一次。
- [obs-re02-300](scenes.md#obs-re02-300)　曹操去见董卓，门卫已经放行，他却主动问为何不搜身看自己有没有带兵刃。

### 轮回记忆碎片

[折棒原话](../theories/README.md#轮回记忆碎片) · [`Return.Minority`](../Zhebang/Return.lean#L126)

- [obs-re04-423](scenes.md#obs-re04-423)　陈宫谈起曹操一向轻狂傲慢，折棒觉得口气像是早已熟识曹操。
- [obs-re07-438](scenes.md#obs-re07-438)　张飞叫人请袁绍出来接驾，折棒将这句话与后来袁绍迎接刘备的场面相对照。
- [obs-re08-280](scenes.md#obs-re08-280)　曹操把情报归于侍奉董卓的半年，折棒指出那时十八路诸侯还没有起兵讨董。

### 刘备摆烂与曹操疯狂

[折棒原话](../theories/README.md#刘备摆烂与曹操疯狂) · [`Return.response`](../Zhebang/Return.lean#L137)

- [obs-095-254](scenes.md#obs-095-254)　有人催刘备从偏门逃走，他却说一辈子总在逃命，问能不能不逃，随后说听天由命。
- [obs-re02-300](scenes.md#obs-re02-300)　曹操去见董卓，门卫已经放行，他却主动问为何不搜身看自己有没有带兵刃。

### 死亡与轮回间歇

[折棒原话](../theories/README.md#死亡与轮回间歇) · [`Return.Intermission`](../Zhebang/Return.lean#L151)

- [obs-223-201](scenes.md#obs-223-201)　曹操说死不可怕，把死比作可以无忧安眠的凉爽夏夜。
- [obs-re02-334](scenes.md#obs-re02-334)　重看刺董情节时，折棒重新引用曹操临终时关于安眠的说法。

### 不同周目的会盟修正

[折棒原话](../theories/README.md#不同周目的会盟修正) · [`Return.assembly`](../Zhebang/Return.lean#L157)

- [obs-re02-469](scenes.md#obs-re02-469)　董卓当着曹操的面骂袁绍，说他今天纠集了十八路诸侯起兵反自己。
- [obs-re02-492](scenes.md#obs-re02-492)　曹操安抚董卓，说袁绍徒有虚名，十八镇诸侯也不是西凉军的对手。

## 时空与地理

### 东海龙王袁术

[折棒原话](../theories/README.md#东海龙王袁术) · [`DragonKing.Laws`](../Zhebang/DragonKing.lean#L14)

- [obs-029-59](scenes.md#obs-029-59)　陶谦说徐州乃四战之地，列举各方诸侯时说“东面的袁术”。

### 徐州城加六郡

[折棒原话](../theories/README.md#徐州城加六郡) · [`Geography.xuIndex`](../Zhebang/Geography.lean#L8)

- [obs-040-365](scenes.md#obs-040-365)　台词把徐州之城与六郡之地并列。

### 州郡县城关混用

[折棒原话](../theories/README.md#州郡县城关混用) · [`Geography.mixed`](../Zhebang/Geography.lean#L19)

- [obs-045-101](scenes.md#obs-045-101)　袁术问庐江城是否拿下，答话称庐江两郡四县五座城池已归主公。
- [obs-057-369](scenes.md#obs-057-369)　台词将徐州城称为中原第一雄关。

### 各州板块持续漂移

[折棒原话](../theories/README.md#各州板块持续漂移) · [`Geography.mobile`](../Zhebang/Geography.lean#L28)

- [obs-090-423](scenes.md#obs-090-423)　曹操谈向荆州用兵，称自己如挥师东进，刘景升会开城乞降。
- [obs-098-198](scenes.md#obs-098-198)　台词称老母居于北方，冀州早就归于了北方。

### 汉中十二郡囊括雍凉关中

[折棒原话](../theories/README.md#汉中十二郡囊括雍凉关中) · [`Geography.Hanzhong`](../Zhebang/Geography.lean#L41)

- [obs-207-131](scenes.md#obs-207-131)　军报称张鲁已降，汉中十二郡已归曹操。
- [obs-210-470](scenes.md#obs-210-470)　台词称汉中一失，刘备便可居高临下出兵中原。
- [obs-212-256](scenes.md#obs-212-256)　问刘备兵至何处，报先锋赵云、黄忠已渡过渭河之滨。
- [obs-213-76](scenes.md#obs-213-76)　汉中战事中报马超从左翼杀至渭河。

### 全天下都在中原

[折棒原话](../theories/README.md#全天下都在中原) · [`Geography.allPlains`](../Zhebang/Geography.lean#L52)

- [obs-057-369](scenes.md#obs-057-369)　台词将徐州城称为中原第一雄关。
- [obs-215-104](scenes.md#obs-215-104)　军报称关羽攻下中原重镇襄阳。
- [obs-242-337](scenes.md#obs-242-337)　台词称刘备大军直逼夷陵，那里是“我中原最后一道屏障”。
- [obs-re07-58](scenes.md#obs-re07-58)　台词称中原十八镇诸侯加盟已占大半天下。

### 武都是中立城池

[折棒原话](../theories/README.md#武都是中立城池) · [`Geography.wuduCompatible`](../Zhebang/Geography.lean#L61)

- [obs-270-458](scenes.md#obs-270-458)　司马懿命孙礼拿下武都，称攻不下武都城就不要回来。
- [obs-271-97](scenes.md#obs-271-97)　探报称蜀军正在急攻县城。

### 江东亡灵骑士越界修正

[折棒原话](../theories/README.md#江东亡灵骑士越界修正) · [`Echoes.Rider`](../Zhebang/Echoes.lean#L17)

- [obs-241-208](scenes.md#obs-241-208)　有人向老将军请命同上战场并为他驾车，折棒指明是程普出战。
- [obs-242-110](scenes.md#obs-242-110)　据折棒描述，程普被一箭射飞。

### 张飞古城三百里无敌领域

[折棒原话](../theories/README.md#张飞古城三百里无敌领域) · [`Fields.ancientCity`](../Zhebang/Fields.lean#L5)

- [obs-081-59](scenes.md#obs-081-59)　周仓说恶盗霸占古城，方圆三百里无人敢惹。
- [obs-081-76](scenes.md#obs-081-76)　折棒回顾距汝南不足八十里，画面字幕另说汝南距此不足二百里。
- [obs-083-268](scenes.md#obs-083-268)　有人报此处距许昌一百三十里，未称这是古城到许昌的距离。

### 陆逊无限连营

[折棒原话](../theories/README.md#陆逊无限连营) · [`Fields.camps`](../Zhebang/Fields.lean#L12)

- [obs-244-61](scenes.md#obs-244-61)　守五天后可继续后撤，五十里外将备好第四道营寨。
- [obs-245-16](scenes.md#obs-245-16)　台词说三十里外已筑好第三道营寨，共二十座。

### 上方谷天意结界

[折棒原话](../theories/README.md#上方谷天意结界) · [`Fields.valley`](../Zhebang/Fields.lean#L18)

- [obs-284-291](scenes.md#obs-284-291)　魏军接到往谷口撤的命令，称谷口仍在己方手中。

### 赵云解说结界

[折棒原话](../theories/README.md#赵云解说结界) · [`Fields.dialogue`](../Zhebang/Fields.lean#L24)

- [obs-168-71](scenes.md#obs-168-71)　危难中赵云还在向刘备说明第三只锦囊何时打开。

### 南郡城退路越走越长

[折棒原话](../theories/README.md#南郡城退路越走越长) · [`Fields.retreat`](../Zhebang/Fields.lean#L30)

- [obs-141-193](scenes.md#obs-141-193)　折棒称周瑜只走进城门两步，撤退时却往回厮杀了很久。

### 张郃闯营昼夜结界

[折棒原话](../theories/README.md#张郃闯营昼夜结界) · [`Fields.campShift`](../Zhebang/Fields.lean#L38)

- [obs-271-447](scenes.md#obs-271-447)　据折棒描述，张郃冲营时喊杀声未断，画面已转为白昼。

### 江东墓地随版本刷新

[折棒原话](../theories/README.md#江东墓地随版本刷新) · [`Fields.cemetery`](../Zhebang/Fields.lean#L46)

- [obs-252-247](scenes.md#obs-252-247)　折棒对照孙权几次到访的画面，指出同一位置的墓不同。

### 夷陵两千里空间结界

[折棒原话](../theories/README.md#夷陵两千里空间结界) · [`Regions.Barrier`](../Zhebang/Regions.lean#L40)

- [obs-244-61](scenes.md#obs-244-61)　守五天后可继续后撤，五十里外将备好第四道营寨。
- [obs-245-142](scenes.md#obs-245-142)　折棒对照黄忠之前攻打的程普营寨，指出营寨外观与位置都未变。

### 夷陵关隘投影拼接

[折棒原话](../theories/README.md#夷陵关隘投影拼接) · [`Regions.Projection`](../Zhebang/Regions.lean#L52)

- [obs-245-375](scenes.md#obs-245-375)　折棒辨认出眼前关隘与洛阳关相似。

### 刘备徐州城内无敌

[折棒原话](../theories/README.md#刘备徐州城内无敌) · [`Regions.Shield`](../Zhebang/Regions.lean#L34)

- [obs-071-196](scenes.md#obs-071-196)　曹军说必须把刘备引出城才能消灭他。

### 传送门空间扭曲后遗症

[折棒原话](../theories/README.md#传送门空间扭曲后遗症) · [`Network.SideEffects`](../Zhebang/Network.lean#L65)

- [obs-re08-289](scenes.md#obs-re08-289)　折棒复看关前画面，确认西凉军正中央出现颤动。

### 各地传送门与巴陵往返

[折棒原话](../theories/README.md#各地传送门与巴陵往返) · [`Portals.examples`](../Zhebang/Portals.lean#L15)

- [obs-028-218](scenes.md#obs-028-218)　台词命人去郿坞召吕布支援。
- [obs-105-479](scenes.md#obs-105-479)　诸葛亮说该回去了，估计博望坡战事已近尾声，折棒感叹他说来就来。
- [obs-111-210](scenes.md#obs-111-210)　白字命水军出洞庭湖，折棒回放首播版时读作出鄱阳湖。
- [obs-146-120](scenes.md#obs-146-120)　折棒回顾刘备已取南郡和襄阳，质疑曹操如何再联系荆南四郡。
- [obs-160-90](scenes.md#obs-160-90)　鲁肃说亲自去了巴陵前线，折棒追问出行时间。

### 马腾传送门落点偏离许昌

[折棒原话](../theories/README.md#马腾传送门落点偏离许昌) · [`Portals.offset`](../Zhebang/Portals.lean#L26)

- [obs-131-340](scenes.md#obs-131-340)　军报称马腾韩遂直奔许昌，马腾前锋已过乌石寨。

### 荆州核心传送门迁到樊城

[折棒原话](../theories/README.md#荆州核心传送门迁到樊城) · [`Portals.fanHub`](../Zhebang/Portals.lean#L34)

- [obs-233-298](scenes.md#obs-233-298)　台词假设曹丕屯兵樊城，视蜀吴胜负南下取江东或西进取汉中。

### 推进到固定地点解锁长安传送门

[折棒原话](../theories/README.md#推进到固定地点解锁长安传送门) · [`Portals.unlock`](../Zhebang/Portals.lean#L42)

- [obs-259-138](scenes.md#obs-259-138)　台词称蜀军距长安不足百里，折棒认为只推进到渭水之西。

### 袁绍忽近忽远

[折棒原话](../theories/README.md#袁绍忽近忽远) · [`Locations.invitations`](../Zhebang/Locations.lean#L8)

- [obs-069-294](scenes.md#obs-069-294)　台词估计袁绍军距此不远。折棒回顾此前兵发黎阳，追问为何又离徐州不远。
- [obs-067-181](scenes.md#obs-067-181)　比较袁绍与曹操时说“袁绍忽近忽远，丞相远近皆察”。
- [obs-re07-48](scenes.md#obs-re07-48)　折棒把“袁绍忽近忽远”与“沿途邀集了十八镇诸侯”两段台词放在一起。

### 长沙高速时区

[折棒原话](../theories/README.md#长沙高速时区) · [`Locations.changsha`](../Zhebang/Locations.lean#L18)

- [obs-151-163](scenes.md#obs-151-163)　关羽提到三十日取长沙的期限和已过十九天。折棒按抵达后与黄忠交手的日子数出两天。

### 长安洛阳道随机刷新中立伏兵

[折棒原话](../theories/README.md#长安洛阳道随机刷新中立伏兵) · [`Locations.ambush`](../Zhebang/Locations.lean#L26)

- [obs-079-95](scenes.md#obs-079-95)　折棒辨认洛阳关这段伏击镜头与另一处镜头相同。

### 国道传送点批量刷新窃听角色

[折棒原话](../theories/README.md#国道传送点批量刷新窃听角色) · [`Network.Multiplicity`](../Zhebang/Network.lean#L50)

- [obs-191-202](scenes.md#obs-191-202)　张松在路上提到刘备，庞统等人突然出现在谈话现场。

### 芒砀山在长安与洛阳之间

[折棒原话](../theories/README.md#芒砀山在长安与洛阳之间) · [`Mangdang.between`](../Zhebang/Mangdang.lean#L11)

- [obs-036-220](scenes.md#obs-036-220)　荀彧说从长安到洛阳必须经过芒砀山一带。
- [obs-037-77](scenes.md#obs-037-77)　台词称袁绍离芒砀山很近，折棒据此重新讨论山的位置。
- [obs-072-263](scenes.md#obs-072-263)　折棒回放从长安到洛阳必须经过芒砀山的台词。

### 曹操搬山秘术

[折棒原话](../theories/README.md#曹操搬山秘术) · [`Mangdang.Relocation`](../Zhebang/Mangdang.lean#L19)

- [obs-072-249](scenes.md#obs-072-249)　来人向关羽报称刘备与张飞被围在芒砀山，未核实军报真假。
- [obs-072-263](scenes.md#obs-072-263)　折棒回放从长安到洛阳必须经过芒砀山的台词。
- [obs-072-311](scenes.md#obs-072-311)　关羽急于出城救援，说芒砀山距此三十多里，眨眼便到。

### 许昌在兖州

[折棒原话](../theories/README.md#许昌在兖州) · [`Districts.xuchang`](../Zhebang/Districts.lean#L8)

- [obs-053-154](scenes.md#obs-053-154)　估计曹操即使现在从兖州出发也至少要五天才能赶到。
- [obs-084-387](scenes.md#obs-084-387)　交涉中要求割让许昌，曹操称许昌是首府，对方提到兖州五郡。

### 汝南郡在冀州境内

[折棒原话](../theories/README.md#汝南郡在冀州境内) · [`Districts.runan`](../Zhebang/Districts.lean#L9)

- [obs-080-88](scenes.md#obs-080-88)　有人指路，称由此向北八十里是汝南，过了汝南就是冀州首府。
- [obs-081-483](scenes.md#obs-081-483)　折棒认出山寨中人是赵云，追问他为何在冀州袁绍家门口占山寨。

### 黄河渡向北八十里到汝南

[折棒原话](../theories/README.md#黄河渡向北八十里到汝南) · [`Districts.Crossing`](../Zhebang/Districts.lean#L22)

- [obs-080-88](scenes.md#obs-080-88)　有人指路，称由此向北八十里是汝南，过了汝南就是冀州首府。
- [obs-081-49](scenes.md#obs-081-49)　台词另说汝南距此不足二百里，未明说此处就是渡口。

### 徐州是兖州和豫州的结合体

[折棒原话](../theories/README.md#徐州是兖州和豫州的结合体) · [`Districts.composite`](../Zhebang/Districts.lean#L31)

- [obs-029-59](scenes.md#obs-029-59)　陶谦说徐州乃四战之地，列举各方诸侯时说“东面的袁术”。

### 小沛归属随位置变化

[折棒原话](../theories/README.md#小沛归属随位置变化) · [`Districts.membership`](../Zhebang/Districts.lean#L37)

- [obs-044-32](scenes.md#obs-044-32)　吕布说来犯小沛又不是犯我徐州。
- [obs-044-40](scenes.md#obs-044-40)　折棒回顾前几集曾把小沛算作徐州的一部分。

### 徐州小沛双重罗生门

[折棒原话](../theories/README.md#徐州小沛双重罗生门) · [`Districts.doubleGate`](../Zhebang/Districts.lean#L45)

- [obs-044-48](scenes.md#obs-044-48)　陈宫说小沛一旦失守，徐州城就失去屏障。
- [obs-052-516](scenes.md#obs-052-516)　刘备说徐州一失，沛城也不保。
- [obs-053-174](scenes.md#obs-053-174)　谈及四天内攻陷沛城，称即使曹操赶来也只能望关兴叹。

### 袁术与曹操攻徐州的不同前置条件

[折棒原话](../theories/README.md#袁术与曹操攻徐州的不同前置条件) · [`Districts.Approach`](../Zhebang/Districts.lean#L52)

- [obs-044-48](scenes.md#obs-044-48)　陈宫说小沛一旦失守，徐州城就失去屏障。
- [obs-048-353](scenes.md#obs-048-353)　折棒并列回顾袁术攻徐州、曹操攻徐州和曹操打袁术三种进攻次序。
- [obs-054-190](scenes.md#obs-054-190)　台词称徐州各郡已落入曹操手中，下邳应尚未陷落。

### 每州都有同名城，攻下一城全州投降

[折棒原话](../theories/README.md#每州都有同名城攻下一城全州投降) · [`Counties.Conquest`](../Zhebang/Counties.lean#L5)

- [obs-032-170](scenes.md#obs-032-170)　报信者说兖州城来信。
- [obs-048-415](scenes.md#obs-048-415)　台词称吕布不知道兖州是座空城。
- [obs-092-65](scenes.md#obs-092-65)　先称袁绍拥有这等城池，再说袁绍建冀州时有意把它建成天下首府。

### 冀州府的三种含义

[折棒原话](../theories/README.md#冀州府的三种含义) · [`Counties.jiOffice`](../Zhebang/Counties.lean#L21)

- [obs-092-37](scenes.md#obs-092-37)　有人赞叹好一座雄伟壮丽的冀州府，并将它与洛阳比较。
- [obs-092-48](scenes.md#obs-092-48)　回放中刘表提到我荆州府的仁义之风。
- [obs-092-65](scenes.md#obs-092-65)　先称袁绍拥有这等城池，再说袁绍建冀州时有意把它建成天下首府。

### 西川十二郡与首播版五十四郡

[折棒原话](../theories/README.md#西川十二郡与首播版五十四郡) · [`Counties.westCount`](../Zhebang/Counties.lean#L34)

- [obs-101-139](scenes.md#obs-101-139)　诸葛亮向刘备展示西川一十二郡的地图。
- [obs-102-26](scenes.md#obs-102-26)　折棒回看首播版，转述改编采用西川五十四郡。

### 当阳三郡从陶谦手中归入冀州

[折棒原话](../theories/README.md#当阳三郡从陶谦手中归入冀州) · [`Counties.dangyang`](../Zhebang/Counties.lean#L45)

- [obs-012-324](scenes.md#obs-012-324)　陶谦质问韩馥为何霸占我当阳三郡不还。
- [obs-098-215](scenes.md#obs-098-215)　折棒回看首播版，蓝字记为“当阳乃冀州辖”。

### 刘表的冀州三城飞地

[折棒原话](../theories/README.md#刘表的冀州三城飞地) · [`Counties.Enclave`](../Zhebang/Counties.lean#L53)

- [obs-017-322](scenes.md#obs-017-322)　刘表称袁绍许诺事成后给他冀州三座城池。

### 徐州对袁绍刘表袁术都是飞地

[折棒原话](../theories/README.md#徐州对袁绍刘表袁术都是飞地) · [`Counties.detached`](../Zhebang/Counties.lean#L65)

- [obs-029-419](scenes.md#obs-029-419)　台词列举冀州袁绍、南阳袁术、平原公孙瓒和荆州刘表都想得到徐州。

### 新三独有的黾郡

[折棒原话](../theories/README.md#新三独有的黾郡) · [`Counties.minRank`](../Zhebang/Counties.lean#L74)

- [obs-222-95](scenes.md#obs-222-95)　有人说华佗到了黾郡，距此二百余里。

### 荆南四郡都是长沙的分身

[折棒原话](../theories/README.md#荆南四郡都是长沙的分身) · [`Counties.clones`](../Zhebang/Counties.lean#L83)

- [obs-148-270](scenes.md#obs-148-270)　据折棒辨认，上一期零陵的吕家寨换了色调就成了桂阳。
- [obs-152-193](scenes.md#obs-152-193)　台词把攻取的地方称为长沙四郡。

### 曹操的驻地始终是许昌

[折棒原话](../theories/README.md#曹操的驻地始终是许昌) · [`Counties.seat`](../Zhebang/Counties.lean#L93)

- [obs-224-290](scenes.md#obs-224-290)　对白对比曹彰二十万兵马和许昌万余守兵，又谈到攻破许昌所需时间。

### 许昌的空城技能

[折棒原话](../theories/README.md#许昌的空城技能) · [`Counties.emptyCapital`](../Zhebang/Counties.lean#L101)

- [obs-091-40](scenes.md#obs-091-40)　有人提议率劲旅奔袭曹操首府许昌。

### 潼关在长安西北、渭水北岸

[折棒原话](../theories/README.md#潼关在长安西北渭水北岸) · [`Itineraries.Sketch`](../Zhebang/Itineraries.lean#L11)

- [obs-186-206](scenes.md#obs-186-206)　折棒查看剧中地图，指出潼关画在长安西北、渭水北面。
- [obs-186-218](scenes.md#obs-186-218)　折棒读图称左冯翊和高陵被画在长安西北，左冯翊紧挨武功。

### 马超在渭水北岸等曹操

[折棒原话](../theories/README.md#马超在渭水北岸等曹操) · [`Itineraries.rendezvous`](../Zhebang/Itineraries.lean#L26)

- [obs-186-398](scenes.md#obs-186-398)　将领说北渡后是一马平川，担心遭西凉骑兵冲杀。
- [obs-186-429](scenes.md#obs-186-429)　曹操说已经决定北进迎敌。

### 街亭忽近忽远

[折棒原话](../theories/README.md#街亭忽近忽远) · [`Itineraries.Jieting`](../Zhebang/Itineraries.lean#L32)

- [obs-262-450](scenes.md#obs-262-450)　折棒回顾诸葛亮已推进至长安附近，还约孟达取洛阳，此时却又要回头守街亭。
- [obs-263-331](scenes.md#obs-263-331)　有人请替马谡，答话说此处离街亭至少有三百多里。
- [obs-263-37](scenes.md#obs-263-37)　马谡与王平来到街亭，台词提到山上林木和屯军。

### 袁绍驻地距许昌二百五十里

[折棒原话](../theories/README.md#袁绍驻地距许昌二百五十里) · [`Itineraries.distanceToXu`](../Zhebang/Itineraries.lean#L41)

- [obs-083-268](scenes.md#obs-083-268)　有人报此处距许昌一百三十里，未称这是古城到许昌的距离。
- [obs-070-283](scenes.md#obs-070-283)　袁绍问许昌有多远，许攸回答才二百五十里。

### 博望城到博望坡的进军方向

[折棒原话](../theories/README.md#博望城到博望坡的进军方向) · [`Itineraries.bowang`](../Zhebang/Itineraries.lean#L51)

- [obs-104-240](scenes.md#obs-104-240)　台词把博望坡称作进军之地、博望城称作驻军之所，命关平在城后等候。

### 苟安返成都的粮道必经新三国道

[折棒原话](../theories/README.md#苟安返成都的粮道必经新三国道) · [`Itineraries.supplyRoute`](../Zhebang/Itineraries.lean#L60)

- [obs-278-163](scenes.md#obs-278-163)　李严称苟安回成都途中从魏使身上搜到信。

### 街亭和关羽墓碑都在新三国道上

[折棒原话](../theories/README.md#街亭和关羽墓碑都在新三国道上) · [`Itineraries.trunk`](../Zhebang/Itineraries.lean#L69)

- [obs-222-40](scenes.md#obs-222-40)　据折棒描述，曹操率百官为关羽戴孝，画面中有墓碑。
- [obs-263-37](scenes.md#obs-263-37)　马谡与王平来到街亭，台词提到山上林木和屯军。

### 小新三国道

[折棒原话](../theories/README.md#小新三国道) · [`Itineraries.reused`](../Zhebang/Itineraries.lean#L76)

- [obs-222-109](scenes.md#obs-222-109)　折棒辨认白天、夜晚和反向行进时出现的同一路景。

### 许昌至荆襄五天

[折棒原话](../theories/README.md#许昌至荆襄五天) · [`Itineraries.jingEstimate`](../Zhebang/Itineraries.lean#L84)

- [obs-096-540](scenes.md#obs-096-540)　曹军预计从许昌进军荆襄需要五天。

### 青州粮草一天直达官渡

[折棒原话](../theories/README.md#青州粮草一天直达官渡) · [`Itineraries.grainEstimate`](../Zhebang/Itineraries.lean#L91)

- [obs-087-218](scenes.md#obs-087-218)　报称青州粮草估计明天运到，未给出启运时刻。

### 西凉到许昌的三种耗时

[折棒原话](../theories/README.md#西凉到许昌的三种耗时) · [`Itineraries.west`](../Zhebang/Itineraries.lean#L104)

- [obs-185-376](scenes.md#obs-185-376)　台词说西凉到许昌至少要走好几天。
- [obs-185-384](scenes.md#obs-185-384)　折棒回看首播版，提到二十天改成了好几天。

### 荆襄天上人间克制天下无敌

[折棒原话](../theories/README.md#荆襄天上人间克制天下无敌) · [`Itineraries.jing`](../Zhebang/Itineraries.lean#L114)

- [obs-095-169](scenes.md#obs-095-169)　刘备称荆襄简直就是天上人间。
- [obs-222-29](scenes.md#obs-222-29)　刘备说二弟天下无敌，不相信关羽会被杀。

### 新野与荆州府的时间流速不同

[折棒原话](../theories/README.md#新野与荆州府的时间流速不同) · [`Itineraries.clocks`](../Zhebang/Itineraries.lean#L120)

- [obs-096-251](scenes.md#obs-096-251)　徐庶说刘备驻新野刚刚一年。

### 徐州城内慢几百倍

[折棒原话](../theories/README.md#徐州城内慢几百倍) · [`LocalTime.slowXu`](../Zhebang/LocalTime.lean#L6)

- [obs-034-282](scenes.md#obs-034-282)　刘备等人在商议吕布来投，外头的人说已等两个时辰。
- [obs-034-294](scenes.md#obs-034-294)　折棒对照徐州城内半日与曹操从徐州回兖州击败吕布的经过。

### 时间长河异变与二袁衰老

[折棒原话](../theories/README.md#时间长河异变与二袁衰老) · [`LocalTime.ageJump`](../Zhebang/LocalTime.lean#L18)

- [obs-047-60](scenes.md#obs-047-60)　袁术自称年过花甲，折棒拿他与四十出头的年龄估算比较。
- [obs-048-13](scenes.md#obs-048-13)　据折棒回顾，袁绍一夜白头。
- [obs-049-235](scenes.md#obs-049-235)　折棒称情节紧接辕门射戟，吕布却已长出胡子。

### 荆州使用徐州时间与刘表六十四岁

[折棒原话](../theories/README.md#荆州使用徐州时间与刘表六十四岁) · [`LocalTime.liuBiao`](../Zhebang/LocalTime.lean#L23)

- [obs-093-352](scenes.md#obs-093-352)　刘表自称六十四岁，折棒回顾刘备投奔时蔡夫人也说刘表六十四岁。

### 天意把曹操的十一月同步给江东

[折棒原话](../theories/README.md#天意把曹操的十一月同步给江东) · [`LocalTime.afterMonths`](../Zhebang/LocalTime.lean#L31)

- [obs-123-222](scenes.md#obs-123-222)　折棒把江东的春水泛滥与曹操一侧的十一月隆冬并列。
- [obs-123-235](scenes.md#obs-123-235)　折棒回述周瑜吐血倒地，醒后感叹人算不如天算。两岸时间被同步是他对这段反应的解释。
- [obs-139-185](scenes.md#obs-139-185)　对白称水蜜桃刚成熟，折棒按张飞三个月没打仗反推故事时间。

### 葭萌关、西川与江东里面一天外界一月

[折棒原话](../theories/README.md#葭萌关西川与江东里面一天外界一月) · [`LocalTime.dayForMonth`](../Zhebang/LocalTime.lean#L40)

- [obs-203-90](scenes.md#obs-203-90)　使者说已经过了数月，马超仍止步关前，奉命班师。
- [obs-203-101](scenes.md#obs-203-101)　折棒比较首轮信使两天来回与再次传信已过数月。
- [obs-211-191](scenes.md#obs-211-191)　折棒对比两边人物容貌，称刘备略添白须，诸葛亮等三人几乎未变。

### 曹魏飞速衰老与刘备阵营容貌不变

[折棒原话](../theories/README.md#曹魏飞速衰老与刘备阵营容貌不变) · [`LocalTime.ageing`](../Zhebang/LocalTime.lean#L49)

- [obs-211-191](scenes.md#obs-211-191)　折棒对比两边人物容貌，称刘备略添白须，诸葛亮等三人几乎未变。

### 刘备取川不到一年按蜀中时间算

[折棒原话](../theories/README.md#刘备取川不到一年按蜀中时间算) · [`LocalTime.conquest`](../Zhebang/LocalTime.lean#L57)

- [obs-210-463](scenes.md#obs-210-463)　台词称刘备取川蜀不到一年就要攻取汉中。

### 樊城城外两个月城内两年

[折棒原话](../theories/README.md#樊城城外两个月城内两年) · [`LocalTime.fancheng`](../Zhebang/LocalTime.lean#L65)

- [obs-218-36](scenes.md#obs-218-36)　突围者说樊城被围两个月，城中老鼠已被吃光。

### 夷陵营寨内外五加三等于半月

[折棒原话](../theories/README.md#夷陵营寨内外五加三等于半月) · [`LocalTime.yiling`](../Zhebang/LocalTime.lean#L72)

- [obs-245-450](scenes.md#obs-245-450)　军中台词称蜀军浴血半月不能前进寸步。
- [obs-245-455](scenes.md#obs-245-455)　折棒按变招前五天和之后三天分段计时。

### 曹魏开春与夷陵酷暑

[折棒原话](../theories/README.md#曹魏开春与夷陵酷暑) · [`LocalTime.seasonGap`](../Zhebang/LocalTime.lean#L82)

- [obs-248-37](scenes.md#obs-248-37)　司马昭说开春连月降雨冲坏祭道，折棒同时提到夷陵酷暑。

### 十八路诸侯不到半个时辰行军六百里

[折棒原话](../theories/README.md#十八路诸侯不到半个时辰行军六百里) · [`Marches.coalition`](../Zhebang/Marches.lean#L5)

- [obs-014-267](scenes.md#obs-014-267)　孙坚追问诸侯在哪，得到六百里外喝酒的答复。
- [obs-016-152](scenes.md#obs-016-152)　孙坚刚进洛阳，传令者报告袁盟主率军快要进城，未报具体耗时。

### 神行太保陶商三日四千里到五千里

[折棒原话](../theories/README.md#神行太保陶商三日四千里到五千里) · [`Marches.tao`](../Zhebang/Marches.lean#L17)

- [obs-031-136](scenes.md#obs-031-136)　陶商提到袁绍和袁术的答复。折棒回顾先找袁绍、袁术，再找公孙瓒。
- [obs-032-125](scenes.md#obs-032-125)　探马报告求援名单中还有刘表，未说明陶商实际到访顺序。
- [obs-032-367](scenes.md#obs-032-367)　折棒认出报刘备来援的人是陶商，认为他已先一步回到徐州。

### 冀州哨骑日行千里

[折棒原话](../theories/README.md#冀州哨骑日行千里) · [`Marches.scout`](../Zhebang/Marches.lean#L29)

- [obs-037-27](scenes.md#obs-037-27)　登上芒砀山时有人报出一天一夜走了五百多里。是否普通部队另见第 108 期回顾。
- [obs-037-60](scenes.md#obs-037-60)　曹操问袁绍有何动静，答话引用冀州探报回哨的消息。

### 孙策三天纵横八百里后立即攻城

[折棒原话](../theories/README.md#孙策三天纵横八百里后立即攻城) · [`Marches.sunCe`](../Zhebang/Marches.lean#L36)

- [obs-045-135](scenes.md#obs-045-135)　孙策称三天内纵横八百里，陆康来不及设防就被攻下城池。

### 单日极限不能连续外推

[折棒原话](../theories/README.md#单日极限不能连续外推) · [`Marches.burst`](../Zhebang/Marches.lean#L45)

- [obs-045-135](scenes.md#obs-045-135)　孙策称三天内纵横八百里，陆康来不及设防就被攻下城池。

### 孙策奔袭不耗马，战马自己攻城

[折棒原话](../theories/README.md#孙策奔袭不耗马战马自己攻城) · [`Marches.losses`](../Zhebang/Marches.lean#L51)

- [obs-045-135](scenes.md#obs-045-135)　孙策称三天内纵横八百里，陆康来不及设防就被攻下城池。
- [obs-045-176](scenes.md#obs-045-176)　孙策报此役损失战马四百余匹。

### 吴军奔袭百里只算热身

[折棒原话](../theories/README.md#吴军奔袭百里只算热身) · [`Marches.warmup`](../Zhebang/Marches.lean#L58)

- [obs-140-341](scenes.md#obs-140-341)　观察周瑜军阵时称吴军奔袭百里毫无倦意。

### 日行一百五十里是龟速

[折棒原话](../theories/README.md#日行一百五十里是龟速) · [`Marches.orderedLi`](../Zhebang/Marches.lean#L63)

- [obs-064-403](scenes.md#obs-064-403)　传令每日必须行军一百五十里，违误战机者斩。

### 袁绍大军两个时辰行军百里

[折棒原话](../theories/README.md#袁绍大军两个时辰行军百里) · [`Marches.column`](../Zhebang/Marches.lean#L68)

- [obs-083-251](scenes.md#obs-083-251)　先头辰时出发，正午过后后军刚出城，队伍前后相连近百里。

### 官渡之后曹军骑兵被削速

[折棒原话](../theories/README.md#官渡之后曹军骑兵被削速) · [`Marches.laterCavalry`](../Zhebang/Marches.lean#L75)

- [obs-108-54](scenes.md#obs-108-54)　折棒回顾追献帝时日行五百里的部队，特意说明并非虎豹骑，又提到从徐州赶回兖州的旧例。
- [obs-108-46](scenes.md#obs-108-46)　刘备一行昨日走二十八里，今日十余里，估计曹军两日便能赶上。折棒由此对比早期追击速度。
- [obs-107-496](scenes.md#obs-107-496)　荀彧报江夏距此三百六十五里，预计铁骑三日内追上。

### 西凉汗血马日行八百与赤兔日行千里

[折棒原话](../theories/README.md#西凉汗血马日行八百与赤兔日行千里) · [`Marches.rangeLi`](../Zhebang/Marches.lean#L87)

- [obs-002-220](scenes.md#obs-002-220)　赠马时称此马可日行八百里。
- [obs-074-417](scenes.md#obs-074-417)　关羽请求试骑赤兔，折棒辨认出路景是新三国国道。

### 关平星夜两日八百多里

[折棒原话](../theories/README.md#关平星夜两日八百多里) · [`Marches.guanPing`](../Zhebang/Marches.lean#L94)

- [obs-200-479](scenes.md#obs-200-479)　来报称关平奉命星夜送急件，两日奔驰八百多里，下马就晕倒。

### 赵云援军星夜步骑同速

[折棒原话](../theories/README.md#赵云援军星夜步骑同速) · [`Marches.nightParity`](../Zhebang/Marches.lean#L101)

- [obs-248-289](scenes.md#obs-248-289)　赵云报步甲、骑兵各一万，诸葛亮另令战骑星夜赶往猇亭。
- [obs-248-298](scenes.md#obs-248-298)　折棒回顾赵云带步骑从西川赶来，质疑两种兵如何同时赶到。

### 关羽出麦城星夜近二百里

[折棒原话](../theories/README.md#关羽出麦城星夜近二百里) · [`Marches.maicheng`](../Zhebang/Marches.lean#L107)

- [obs-220-54](scenes.md#obs-220-54)　关羽说出麦城快二百里，要求让赤兔马休息。

### 祁山大营至上方谷往返四个时辰

[折棒原话](../theories/README.md#祁山大营至上方谷往返四个时辰) · [`Marches.roundHours`](../Zhebang/Marches.lean#L112)

- [obs-284-178](scenes.md#obs-284-178)　说起祁山大营相距八十多里，折棒回放姜维说自己从寨楼上看见上方谷太平无事。

### 江东时间线整体后移

[折棒原话](../theories/README.md#江东时间线整体后移) · [`Echoes.early`](../Zhebang/Echoes.lean#L6)

- [obs-110-136](scenes.md#obs-110-136)　孙坚中箭身亡被说成多年前，折棒回看首播版听到十年前。
- [obs-156-96](scenes.md#obs-156-96)　孙权之妹刚及笄，折棒对照孙坚已死十八年。

### 天意截断时间长河

[折棒原话](../theories/README.md#天意截断时间长河) · [`Scenes.sourceTime`](../Zhebang/Scenes.lean#L61)

- [obs-255-458](scenes.md#obs-255-458)　曹丕败后悔未听劝，折棒指出其随即下线，中间没有演七擒孟获。

### 卧龙出山到夷陵蜀汉正好二十年

[折棒原话](../theories/README.md#卧龙出山到夷陵蜀汉正好二十年) · [`Timelines.wolong`](../Zhebang/Timelines.lean#L6)

- [obs-251-345](scenes.md#obs-251-345)　刘备重提安天下的期限，说已过去二十几年。

### 按成都时间北伐十年

[折棒原话](../theories/README.md#按成都时间北伐十年) · [`Timelines.north`](../Zhebang/Timelines.lean#L12)

- [obs-279-140](scenes.md#obs-279-140)　刘禅叮嘱诸葛亮保重身体，提到这十年下来。
- [obs-285-79](scenes.md#obs-285-79)　诸葛亮自述北伐十年。

### 孙乾追随二十三年与三十五年

[折棒原话](../theories/README.md#孙乾追随二十三年与三十五年) · [`Timelines.service`](../Zhebang/Timelines.lean#L18)

- [obs-232-218](scenes.md#obs-232-218)　孙乾自称从中平三年起追随刘备，算来二十三年。

### 长沙多耽误一天就到三十日之限

[折棒原话](../theories/README.md#长沙多耽误一天就到三十日之限) · [`Timelines.changsha`](../Zhebang/Timelines.lean#L25)

- [obs-151-163](scenes.md#obs-151-163)　关羽提到三十日取长沙的期限和已过十九天。折棒按抵达后与黄忠交手的日子数出两天。
- [obs-154-354](scenes.md#obs-154-354)　折棒按半年、一个月、三个月合计，赤壁到刘琦去世还不足一年。

### 陈宫浪迹四方至多一个月

[折棒原话](../theories/README.md#陈宫浪迹四方至多一个月) · [`Timelines.wander`](../Zhebang/Timelines.lean#L32)

- [obs-026-182](scenes.md#obs-026-182)　陈宫自述寻主数月无果，又回到长安。

### 曹操不到三天抵徐州瞬移回兖州

[折棒原话](../theories/README.md#曹操不到三天抵徐州瞬移回兖州) · [`Timelines.xuzhou`](../Zhebang/Timelines.lean#L36)

- [obs-035-201](scenes.md#obs-035-201)　曹操自述数月来在兖州和徐州两地苦战。
- [obs-035-206](scenes.md#obs-035-206)　折棒说赶到徐州不到三天，返兖州是瞬移，另用半天击败吕布。

### 袁术估庐江八百里往返至少二十天

[折棒原话](../theories/README.md#袁术估庐江八百里往返至少二十天) · [`Timelines.lujiang`](../Zhebang/Timelines.lean#L42)

- [obs-045-72](scenes.md#obs-045-72)　袁术说庐江距此八百多里，来回至少要二十天。里程为单程。

### 西川至许昌十日与月余两版

[折棒原话](../theories/README.md#西川至许昌十日与月余两版) · [`Timelines.xuchang`](../Zhebang/Timelines.lean#L48)

- [obs-189-353](scenes.md#obs-189-353)　来人预告次日出川，月余后到许昌。

### 葭萌关到汉中首次传信两天往返

[折棒原话](../theories/README.md#葭萌关到汉中首次传信两天往返) · [`Timelines.dispatch`](../Zhebang/Timelines.lean#L52)

- [obs-203-101](scenes.md#obs-203-101)　折棒比较首轮信使两天来回与再次传信已过数月。

### 刘备入川两年或在打张鲁

[折棒原话](../theories/README.md#刘备入川两年或在打张鲁) · [`Timelines.zhang`](../Zhebang/Timelines.lean#L58)

- [obs-201-219](scenes.md#obs-201-219)　刘璋回忆两年前请刘备入川抗击张鲁。

### 刘备入吴几天诸葛亮老了五六年

[折棒原话](../theories/README.md#刘备入吴几天诸葛亮老了五六年) · [`Timelines.ageing`](../Zhebang/Timelines.lean#L62)

- [obs-244-224](scenes.md#obs-244-224)　折棒对比刘备出发前和进入江东几天后的镜头，诸葛亮两鬓已斑白。

### 徐州打好几天外界可能只过两分钟

[折棒原话](../theories/README.md#徐州打好几天外界可能只过两分钟) · [`ClockCases.duel`](../Zhebang/ClockCases.lean#L5)

- [obs-071-371](scenes.md#obs-071-371)　颜良奉命攻许昌，折棒回顾刘曹攻城战已经打了好几天。

### 袁绍军二百五十里不到一天

[折棒原话](../theories/README.md#袁绍军二百五十里不到一天) · [`ClockCases.approach`](../Zhebang/ClockCases.lean#L11)

- [obs-071-375](scenes.md#obs-071-375)　折棒引用许攸所说距离估计袁军攻许昌所需时间。

### 周瑜攻南郡月余已满三十天

[折棒原话](../theories/README.md#周瑜攻南郡月余已满三十天) · [`ClockCases.nanjun`](../Zhebang/ClockCases.lean#L15)

- [obs-142-395](scenes.md#obs-142-395)　刘备方重提取不下南郡就换人攻取的约定，折棒回顾三十天期限和已攻月余的自述。

### 鲁肃说赤壁过去半年还差一两个月

[折棒原话](../theories/README.md#鲁肃说赤壁过去半年还差一两个月) · [`ClockCases.chibi`](../Zhebang/ClockCases.lean#L19)

- [obs-144-486](scenes.md#obs-144-486)　鲁肃说半年前江东举国之力败曹于赤壁。

### 曹操陈宫同行也有时差吗

[折棒原话](../theories/README.md#曹操陈宫同行也有时差吗) · [`ClockCases.escape`](../Zhebang/ClockCases.lean#L27)

- [obs-re06-407](scenes.md#obs-re06-407)　陈宫说昨天救了曹操，折棒回引曹操关于两天两夜未进食的说法。
