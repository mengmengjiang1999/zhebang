# 剧情观测库

47 条观测 · 关联 33/87 条原理论 · [按期回查](scenes.md) · [数据表](events.tsv)

先读剧情，再点「折棒原话」看解释。观测编号按期号与字幕起始行编排，同一事件可以关联多条理论。期号是解说期数，时间是视频位置。

「台词」记录白字中的说法，人物可能误判。「画面」据折棒描述的镜头整理，未逐帧核验。「转述」依据蓝字回顾，可能跨期。观测均为整理者摘述，原文以双轨字幕和视频为准。

维护时修改 events.tsv，行号包含表头。运行 python3 scripts/observations.py 和 python3 scripts/originals.py 刷新索引，追加 --check 可检查一致性。更新字幕子模块时须复核行号。

## 时空与地理

### 小沛环徐州运动

[折棒原话](../theories/README.md#小沛环徐州运动) · [`World.Laws`](../Zhebang/World.lean#L25)

- [obs-043-190](scenes.md#obs-043-190)　说到去看守徐州的北大门，折棒指出此行去的是小沛。
- [obs-043-196](scenes.md#obs-043-196)　陈宫让曹豹打开南城门。小沛在南边是折棒据进城方向提出的反问。
- [obs-052-218](scenes.md#obs-052-218)　吕布从徐州打小沛时下令到南关集结。折棒回顾此前两次相反的方向线索。

### 时间流速不同

[折棒原话](../theories/README.md#时间流速不同) · [`Atlas.Periods`](../Zhebang/Atlas.lean#L23)

- [obs-046-75](scenes.md#obs-046-75)　孙策对周瑜说这是十年来最高兴的一天。把十年从孙坚之死算起是折棒的读法。
- [obs-171-153](scenes.md#obs-171-153)　鲁肃说借地之约在两年前，折棒按甘夫人去世、赴吴娶亲的顺序回顾，称刘备在东吴只待了半年。

### 隔江两岸的时间流速

[折棒原话](../theories/README.md#隔江两岸的时间流速) · [`Atlas.Shores`](../Zhebang/Atlas.lean#L34)

- [obs-123-222](scenes.md#obs-123-222)　折棒把江东的春水泛滥与曹操一侧的十一月隆冬并列。

### 新三国道与传送门

[折棒原话](../theories/README.md#新三国道与传送门) · [`Atlas.Roads`](../Zhebang/Atlas.lean#L45)

- [obs-127-186](scenes.md#obs-127-186)　剧中介绍华容道崎岖却近五十里，折棒认出镜头里又是那条大路，追问为何能把曹操赶往东吴。
- [obs-191-202](scenes.md#obs-191-202)　张松在路上提到刘备，庞统等人突然出现在谈话现场。
- [obs-108-54](scenes.md#obs-108-54)　折棒回顾追献帝时日行五百里的部队，特意说明并非虎豹骑，又提到从徐州赶回兖州的旧例。
- [obs-231-244](scenes.md#obs-231-244)　诸葛亮说由荆州起兵，南征北伐，车船步马皆可日行百里。台词没有说是额外增加百里。

### 西凉的传送门技术

[折棒原话](../theories/README.md#西凉的传送门技术) · [`Atlas.Leads`](../Zhebang/Atlas.lean#L56)

- [obs-181-233](scenes.md#obs-181-233)　马腾之子提出趁南下先取长安再占许昌。折棒又提起马腾从西凉赶到陈留会盟。
- [obs-182-256](scenes.md#obs-182-256)　镜头已到曹丕出城三十里迎接马腾，折棒追问马腾如何到得这么快。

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

### 异次元空间与不可选中

[折棒原话](../theories/README.md#异次元空间与不可选中) · [`Scenes.selectable`](../Zhebang/Scenes.lean#L72)

- [obs-200-240](scenes.md#obs-200-240)　魏延自述一直跟在庞统身边，折棒追问万箭齐发时他如何躲过。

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

### 曹操普通部队日行五百里

[折棒原话](../theories/README.md#曹操普通部队日行五百里) · [`Pace.caoOrdinary`](../Zhebang/Pace.lean#L21)

- [obs-108-54](scenes.md#obs-108-54)　折棒回顾追献帝时日行五百里的部队，特意说明并非虎豹骑，又提到从徐州赶回兖州的旧例。
- [obs-108-46](scenes.md#obs-108-46)　刘备一行昨日走二十八里，今日十余里，估计曹军两日便能赶上。折棒由此对比早期追击速度。

### 星夜赶路加成

[折棒原话](../theories/README.md#星夜赶路加成) · [`Pace.baseline`](../Zhebang/Pace.lean#L7)

- [obs-153-527](scenes.md#obs-153-527)　鲁肃见明月当头，要马上渡江，说明天便可进荆州城，谢绝留宿。
- [obs-186-352](scenes.md#obs-186-352)　曹操命各部星夜渡渭河，到河北扎营迎敌。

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

### 陆逊的火无敌光环

[折棒原话](../theories/README.md#陆逊的火无敌光环) · [`Regions.Fire`](../Zhebang/Regions.lean#L62)

- [obs-248-355](scenes.md#obs-248-355)　火雨中吴军将领仍带队冲向刘备中军帐，折棒注意到着火的马。

### 长安洛阳联动

[折棒原话](../theories/README.md#长安洛阳联动) · [`Claims.Twin`](../Zhebang/Claims.lean#L56)

- [obs-260-345](scenes.md#obs-260-345)　诸葛亮给孟达指定出兵日期，折棒指出双方约在同一天分别攻打洛阳和长安。
