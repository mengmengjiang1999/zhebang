# 剧情观测库

116 条观测 · 关联 71/87 条原理论 · [按期回查](scenes.md) · [数据表](events.tsv)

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

- [obs-131-158](scenes.md#obs-131-158)　曹操向许攸夸口，消息真假隔着三百里也闻得出来。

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

### 江东大都督的代价

[折棒原话](../theories/README.md#江东大都督的代价) · [`Fate.Laws`](../Zhebang/Fate.lean#L28)

- [obs-174-33](scenes.md#obs-174-33)　鲁肃说自己与周瑜政见不一，孙权也没料到周瑜会举荐他接任大都督。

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

## 天意与灵魂锁链

### 玉玺是天意之力的实质化

[折棒原话](../theories/README.md#玉玺是天意之力的实质化) · [`Return.Mandate`](../Zhebang/Return.lean#L46)

- [obs-re04-24](scenes.md#obs-re04-24)　董卓令太常用天子玉玺发诏，火速传到各郡州县，要求各地军民抓捕曹操。

### 观测天意的代价

[折棒原话](../theories/README.md#观测天意的代价) · [`Providence.Costs`](../Zhebang/Providence.lean#L37)

- [obs-206-430](scenes.md#obs-206-430)　鲁肃当众解释为何要救关羽，若关羽死在江东，孙刘还会再战，最后都将被曹操吞并。旁人听不见是折棒的调侃。

### 老太监与天意化身

[折棒原话](../theories/README.md#老太监与天意化身) · [`Return.Eunuch`](../Zhebang/Return.lean#L73)

- [obs-re02-138](scenes.md#obs-re02-138)　折棒举司马懿与曹睿交谈为例，称老太监也在场，事后朝中却仍有传言。
