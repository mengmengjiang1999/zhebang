# 折棒理论 · 用 Lean 研究《新三国》

假设小沛真的绕徐州转，新三国国道也真的有传送门。生活在这个世界里的人，能从这些规则推出什么？

受 [lean-cn-law](https://github.com/lean-cn-law/lean-cn-law) 启发，本项目把 B 站 UP 主「吃蛋挞的折棒」对《新三国》的解说整理成一套虚构世界的公理，用 Lean 4 推演后果。字幕里的猜想可以作为世界设定采纳。能从已有规则推出的结论，才在相应模型中称为定理。

**当前进度**　已扫描 298 期的 88,312 条折棒蓝字，保留 3,781 条候选。原理论模型引用 218 期的 962 处字幕，均来自折棒蓝字。Lean 已验证 366 条定理。文字仍在校对。

[分批理论目录](#后续分批建模) · [分期覆盖](theories/coverage.tsv) · [候选与上下文](theories/candidates.tsv) · [正式引用与视频定位](theories/sources.tsv) · [定理索引](theories/proofs.tsv)

## 获取完整项目

主仓库保留 Lean 模型、理论证据和工具脚本。[双轨字幕](https://github.com/new3-research/zhebang-subtitles)和[折棒梗库](https://github.com/new3-research/zhebang-memes)是两个独立仓库，分别挂载到 `data/` 和 `memes/`。首次克隆请带上子模块。

```sh
git clone --recurse-submodules https://github.com/new3-research/zhebang.git
cd zhebang
```

已有工作副本在拉取主仓库后，运行 `git submodule update --init --recursive`。从迁移前的个人仓库克隆的用户可先执行 `git remote set-url origin https://github.com/new3-research/zhebang.git`。网页链接指向各库的最新版本，复现模型时以主仓库锁定的提交为准。

## 剧情观测库

[按七类浏览](observations/categories.md) · [Lean 类型与查询示例](observations/model.md) · [结构化细项](observations/details.tsv)

L0 保存双轨字幕，L1 将 310 场观测分为 446 项记录，L2 通过 361 条关联接入全部 189 条折棒原理论。每个实例都能查到场景出处、关联理论的原话和 Lean 定义。这里只登记和查验关联，不从剧情自动推出世界规律。

[按理论查观测](observations/README.md) · [按期查史料与关联理论](observations/scenes.md) · [逐行反查字幕](observations/sources.tsv) · [观测数据表](observations/events.tsv)

[时间与行军复核](observations/chronology.md) · [时间与行军线索](observations/chronology.tsv)

[地理复核记录](observations/geography.md) · [逐句检索线索](observations/geography.tsv)

[东海龙王袁术](Zhebang/DragonKing.lean)把陶谦的“东面的袁术”与折棒的海域解释分开。第 031 期说袁术驻扎东海龙宫，第 033 期提出他可以派虾兵蟹将接管徐州。

例如[小沛](observations/README.md#小沛环徐州运动)的北大门、南城门和南关集结分别记录。每条观测可回看双轨字幕与视频，也能查到折棒提出解释时的蓝字和已有 Lean 定义。台词、镜头描述和解说转述分开标注。

## 折棒原理论库

[查看 189 条原理论与 Lean 模型的逐条对照](theories/models.md) · [下载对照表](theories/models.tsv)

每条都能查到蓝字、形式化范围、定义和代表定理。比如十六字兵法只决定胜负交替，曹操的“垫子战术”还要求先小败、再大胜。模型给出了同样符合十六字兵法、但下一场只小胜的例子。猜想和反问按条件检验，不能据此认定剧情必然符合这些规则。

[按主题读折棒原话](theories/README.md) · [按名称、期号和蓝字检索](theories/originals.tsv)

想知道折棒究竟怎么说，可以从[小沛环徐州运动](theories/README.md#小沛环徐州运动)、[曹氏兵法与胜负](theories/README.md#曹氏兵法与胜负)、[荀彧忠臣反贼横跳](theories/README.md#荀彧忠臣反贼横跳)读起。标题方便检索，正文只摘蓝字。每句都有视频定位。原理论独立收录，无需先做 Lean 建模。

## 新三国梗库

[按期浏览梗库](https://github.com/new3-research/zhebang-memes/blob/main/catalogue.md) · [梗的出处与收录规则](https://github.com/new3-research/zhebang-memes/blob/main/README.md) · [查台词与折棒点评](https://github.com/new3-research/zhebang-memes/blob/main/index.tsv) · [查跨期复用](https://github.com/new3-research/zhebang-memes/blob/main/reuses.tsv)

“天子贬值了”“春秋胡言乱语”“兵法教出来的都是呆子”“医死的人越多，医术越高明”都可以从这里查。梗库单独记录原片白字、折棒蓝字、梗点和视频时间，不计入 Lean 定理。

## 参与项目

打开[任务认领与模型复核看板](https://github.com/users/mengmengjiang1999/projects/3/views/1)，选择待认领或待复核的任务，在对应 Issue 下留言说明范围。可以按任务类型（Track）、理论主题（Department）和所需技能（Skill Track）筛选。字幕考据可以直接在 Issue 中提交期号、时间点和原文。修改代码请关联 PR 并附验证结果。

## 第一次来，从哪里看起？

- **想看一个梗如何变成定理**　从[小沛卫星说原视频](https://www.bilibili.com/video/BV1dBche3Eur/?t=20)开始，对照[第 044 期字幕](https://github.com/new3-research/zhebang-subtitles/blob/main/044/context.tsv)和[世界模型](Zhebang/World.lean)。
- **想查某个人物**　打开[人物卡片](people/cards.md)，搜索姓名。卡片里的引用标记可以在[证据表](theories/sources.tsv)中查到期号、原文和视频时间点。
- **想自己验证**　按[复核步骤](#复核)运行 Lean 和 Python 检查。只读理论和证明无需下载视频或重新识别字幕。

本仓库是个人整理的非官方研究项目。Lean 验证的是给定假设能否推出结论。折棒的原话、为建模补充的假设和最终推论需要分开阅读。

## 折棒说了什么，哪些还需要假设？

[跨期推论与反例](Zhebang/Readings.lean)区分三种情况。

- **哀兵看人数。** [071 期 04:27](https://www.bilibili.com/video/BV1UmRYYHEth/?t=267)明确说只判定伤亡人数。换掉名单、保持人数，判定不变。即使知道某次折损几千人触发了哀兵，也推不出最低触发人数。
- **庞统的耳语。** [199 期 06:05](https://www.bilibili.com/video/BV1U8yABvErE/?t=365)说耳语能「负负得正」。这里假设耳语能遮住计划内容并避开直接宣告，窃听角色照常刷新。与 247 期的三人会谈对照，增加第三人能阻止刷新，却仍可能发出世界公告。可直接对照 [stillSpawned](Zhebang/Readings.lean#L50) 和 [thirdGuestRisk](Zhebang/Readings.lean#L55)。前者依赖耳语假设，后者只用到人数与公告规则。
- **祁山、五丈原、陈仓贴在一起。** [287 期 01:50](https://www.bilibili.com/video/BV17f5i6zEWA/?t=110)提出这个猜想。把「贴」理解为三地相连，祁山和五丈原仍可能不直通。只有加上两两直连等更强条件，才能从中推出直达。285、286 期的路线仅用于对照。

### 折棒说的打工和转正

[角色与兼职模型](Zhebang/Casting.lean)按折棒的玩笑记录角色分工，不考证现实演员表。082、090 期说孙乾能在曹、孙、刘三家打工。162 期简雍代演孙乾，孙乾去东吴当伏兵，所以代演关系不能沿链条传递。153 期龙套哥演刘贤，唐小虎演蒋钦。206 期明确蒋钦是唐小虎的正职。模型把秦宓、廖化记作后续兼职，保留正职。

### 新三的行军速度

[行军模型](Zhebang/Pace.lean)沿用[荆州加成](Zhebang/Discoveries.lean)。131、231 期给出日行 300 里的基准，拿下荆州后是 400 里。按此尺度，064 期的「龟速」150 里只有基准的一半，071 期的 250 里也不到一天的里程。108 期曹操普通部队日行 500 里，单靠荆州加成解释不了。星夜赶路的加成没有定值。徐州到兖州的传送另列，不折算为日行里数。

### 三个跨期推论

- **到底少了几路诸侯？** re08 里场上 18 人包括两位来宾。按一个身影至多代表一路、其余均为代表的约定，缺额是两路加上重复席位数。若一人重复出现一次，缺额变成三路。[会盟计数证明](Zhebang/Assembly.lean)
- **曹操四连败是否推翻了第一定律？** 单独采用立即结算版 ELO 时，连续两败已经不成立。汉中禁魔版允许胜负保持。若采纳第 247 期的延迟结算，还能区分“已经积累”和“已经触发”。[地域规则](Zhebang/Regions.lean)和[延迟结算](Zhebang/Settlement.lean)
- **荀彧还能再跳反吗？** 第 060、064 期的两次身份切换会回到起点。采用第 209 期的天意定格后，任意多次相同操作都保留忠臣身份。[身份模型](Zhebang/Conversion.lean)

### 筛选边界

逐期扫描蓝字，用规则名称、反复出现的术语、猜想和反问等线索提取候选，再结合前后文选取可明确表达为条件、状态变化或约束的说法。合并重复例子，保留修订、例外和相互竞争的读法。广告、纯粹评演技或措辞、一次性剧情复述没有直接列作世界公理。剧中人物的观点、折棒引用的观众猜想与他的反问按条件假说处理。

候选表保留了尚未直接引用的命中和误匹配。“命中主题”是检索建议，正式引用以标记和 Lean 注释为准。一个理论可能有多条推论，一处字幕也可能支持多个模块。扫描覆盖全系列，不能排除 OCR 错漏、跨行暗示和没有命中提示词的梗。视频定位使用字幕时间，尚未逐条核看原视频。

## 人物模型

[人物卡片](people/cards.md) · [人物目录](people/README.md) · [413 个姓名及称呼条目](people/index.tsv) · [Lean 人物定义](Zhebang/People.lean) · [关羽本体与化身](Zhebang/ThreeGuan.lean)

按人工整理的姓名与称呼检索两轨字幕，394 个条目有蓝字记录，19 个仅匹配白字。提及次数与剧情出场次数分开。其中 79 个条目已关联 140 条具体说法，其余只记录提名。可从[关羽](people/cards.md#关羽)、[孙乾](people/cards.md#孙乾)、[周仓](people/cards.md#周仓)三张卡交叉查证。

## 折棒世界的公理与定理

[World.lean](Zhebang/World.lean) 用 `Laws w` 表示世界 w 遵守的规则。每条推论明确携带所需前提。构造出的实例 `minimal` 同时满足三条规则，因此可以在同一个世界里讨论它们。

| 采纳的公理 | 建模约定 | 推出的定理 |
| --- | --- | --- |
| [第 44 期](https://github.com/new3-research/zhebang-subtitles/blob/main/044/context.tsv) · 小沛环徐州运动 | 每转过四分之一圈记录一次相对方位，用北、东、南、西表示四个阶段。没有设定每圈需要几天。 | 从南边出发，半圈后在北边，一圈后回到原方位。 |
| [第 127 期](https://github.com/new3-research/zhebang-subtitles/blob/main/127/context.tsv) · 国道可传送到东吴 | 将新三国国道抽象为一个入口，记录可达的目的地。 | 与下一条合用，入口不能唯一决定出口。 |
| [第 183 期](https://github.com/new3-research/zhebang-subtitles/blob/main/183/context.tsv) · 国道可传送到许昌 | 两条通路在同一套规则下可用，未规定返程。 | 存在满足全部公理、却无法从东吴反向传回国道的世界。 |

这里的四分之一圈是采样单位。将两次出行归入同一个入口也是模型选择。若后来发现不同路段、时辰或口令决定出口，就可以把这些条件加入模型，再检验新的预测。

[分集目录](https://github.com/new3-research/zhebang-subtitles/blob/main/index.tsv) · [对照稿示例](https://github.com/new3-research/zhebang-subtitles/blob/main/043/context.tsv) · [跨期查找](#跨期查找) · [识别与校对](#识别与校对)

## 从折棒蓝字提取的八条规则

[Discoveries.lean](Zhebang/Discoveries.lean) 把每套规则写成可以单独采用的前提。下表按解说期号列出出处，时间指向蓝字。前两列记录折棒的说法，最后一列说明模型做了哪些取舍。

| 规则 | 解说出处 | 模型与推论 |
| --- | --- | --- |
| 荆益连携 | [231 · 08:53](https://github.com/new3-research/zhebang-subtitles/blob/main/231/context.tsv) 修正“益州有无尽资源”，[267 · 01:41](https://github.com/new3-research/zhebang-subtitles/blob/main/267/context.tsv) 再次使用 | 两州齐备是必要条件。失荆州后，即使保有益州也无法触发。具体实例允许两州齐备就触发，公理保留其他条件的可能。 |
| 荆州移速加成 | [231 · 09:48](https://github.com/new3-research/zhebang-subtitles/blob/main/231/context.tsv) 每日多走百里 | 固定其他条件，失荆州同时失去这百里加成。用折棒的例子验证了基础日行 300 里加成后为 400 里。 |
| 国道单向门 | [231 · 09:40](https://github.com/new3-research/zhebang-subtitles/blob/main/231/context.tsv) 很多门有去无回 | 保守地要求至少一条单向通路。由此排除所有门都能原路返回的地图，具体哪条门单向仍未确定。 |
| 密谈刷新窃听角色 | [155 · 19:22](https://github.com/new3-research/zhebang-subtitles/blob/main/155/context.tsv) 提出，[194 · 03:50](https://github.com/new3-research/zhebang-subtitles/blob/main/194/context.tsv) 庞统刷新，[247 · 16:05、20:21](https://github.com/new3-research/zhebang-subtitles/blob/main/247/context.tsv) 出现例外和三人会谈，[re02 · 04:02](https://github.com/new3-research/zhebang-subtitles/blob/main/re02/context.tsv) 提出天意干预 | 采用人数恰好为二才刷新的强读法。天意化身或傀儡参与时解除约束。构造两种都符合规则的世界，说明有天意参与也未必失效。第 247 期的例外原因仍待核实。 |
| 新三第一定律与 ELO | [086 · 05:14](https://github.com/new3-research/zhebang-subtitles/blob/main/086/context.tsv) 败兵必哀，哀兵必胜；[087 · 02:40](https://github.com/new3-research/zhebang-subtitles/blob/main/087/context.tsv) 胜兵必骄，骄兵必败；[284 · 00:24](https://github.com/new3-research/zhebang-subtitles/blob/main/284/context.tsv) 再用前半条 | 若同一方每场都立即结算且只有胜败，胜负隔场重复。把[211 · 18:53](https://github.com/new3-research/zhebang-subtitles/blob/main/211/context.tsv)的四连败代入，三次相邻结算都违反强版规则。 |
| 事不过三 | [257 · 04:47](https://github.com/new3-research/zhebang-subtitles/blob/main/257/context.tsv) 折棒用它解释七擒孟获为何不合世界法则 | 只取第 211 期讨论的连败情形。强版 ELO 推出不能四连败，反过来不成立。三败一胜就是反例。 |
| 灵魂锁链与天意侵蚀 | [233 · 17:11](https://github.com/new3-research/zhebang-subtitles/blob/main/233/context.tsv) 一人死亡后开始结算，其他人被加速侵蚀；[290 · 08:51](https://github.com/new3-research/zhebang-subtitles/blob/main/290/context.tsv) 另有侵蚀引发衰老的例子 | 将加速解释为每期侵蚀增量严格高于同期基线，以自然数计量。从相同起点经过 n 期，累计差至少为 n。没有假设固定死亡阈值，也没有把司马懿列为锁链成员。 |
| 群众附和 | [re08 · 00:48](https://github.com/new3-research/zhebang-subtitles/blob/main/re08/context.tsv) 谁说什么都“啊对对对” | 将同一议题的两种相反意见编码为真假。群众跟着复述时，公开表态不可能恒定，内心立场仍未知。 |

复核时运行 `python3 scripts/check_evidence.py`，可按 Lean 注释中的英文标记找到对应字幕和视频秒级链接。上表是首批筛选结果，尚未逐句人工复核全系列。

## 理论与台词的边界

编剧写出的地点、时间、人数等前后矛盾只留在字幕中。折棒从中另行提出的世界规则可以建模。例如“小沛环徐州运动”采用第 044 期的卫星说，不要求先证明第 043 期两句台词互相矛盾。行军速度也不靠把互相冲突的数字取平均来决定。

早期的[台词比较](notes/Cases.lean)和[方位推断](notes/Xiaopei.lean)留作历史笔记，独立于 `import Zhebang`、核心定理计数和正式证据表。字幕全文照常可查。

### 复核

使用 Lean 4.36.0 标准库和 Python 3。从仓库根目录运行以下命令。

```sh
lake build
lake env lean Audit.lean
python3 scripts/check.py
python3 scripts/check_evidence.py
python3 scripts/originals.py --check
python3 scripts/observations.py --check
python3 scripts/observation_models.py --check
python3 scripts/geography.py --check
python3 scripts/chronology.py --check
python3 scripts/screen.py --check
python3 scripts/models.py --check
lake env lean CheckModels.lean
lake env lean CheckObservations.lean
python3 scripts/people.py --check
```

[证明依赖清单](Audit.lean)逐条输出定理所用的公理。[字幕核对脚本](scripts/check_evidence.py)按期号、来源、时间和原文核对所有引用点。它能发现字幕修订造成的引用变化。将台词解释成数学前提这一步仍需人工判断。

补录原理论时，在 `theories/originals.tsv` 逐行填写主题、检索名、期号、开始时间和折棒蓝字，运行 `python3 scripts/originals.py` 核对原文并生成阅读页。

维护[模型登记表](theories/models.tsv)时，请填写检索名、定义、代表定理和采用的解释。更新下方索引后运行 `python3 scripts/models.py` 生成对照页。`--check` 会报告缺失条目、模块缺少原句引用或索引过期。[Lean 依赖检查](CheckModels.lean)还会验证定理的类型或证明直接或间接引用了登记的定义。解释是否忠实于折棒原意仍需结合上下文判断。

更新字幕或 Lean 后，运行 `python3 scripts/screen.py` 重建 `theories/` 下四张表。加 `--check` 仅检查差异。它还核对扫描范围、引用标记唯一性与审计清单中的定理名。定理索引指向源码行，打开同一段注释中的英文标记即可在正式引用表找到原文和视频链接。

## 字幕语料

解说与剧集内容的权利归各自权利人所有。仓库中的文字来自画面识别与人工校对，可能有漏字、错字或分轨错误。引用时请回看原视频。欢迎通过 [Issues](https://github.com/new3-research/zhebang/issues) 提交校对或反馈权利问题，请附期号、时间点与对应片段。校对时请保留「苟卡」「开无双」等游戏术语。

按[吃蛋挞的折棒的 B 站合集](https://space.bilibili.com/8878219/lists/4058111?type=season)编号。正篇用 `001` 至 `290`，重制版用 `re01` 至 `re08`。期号和时间都以折棒的剪辑为准，和电视剧集号、原片播放时间没有一一对应关系。

共 298 期，包含 596 个分轨字幕文件和 298 份对照稿。统计按字幕条目计算，蓝字和白字可在同一时间段出现。

| 范围 | 期数 | 折棒解说 | 原片字幕 |
| --- | ---: | ---: | ---: |
| 正篇 | 290 | 85,848 | 69,297 |
| 重制版 | 8 | 2,464 | 2,246 |
| 合计 | 298 | 88,312 | 71,543 |

[分集目录](https://github.com/new3-research/zhebang-subtitles/blob/main/index.tsv)记录标题、BV 号、aid、cid、时长（秒）和原视频链接。可以直接在 `data` 下按期号打开文件夹。

| 文件 | 内容 |
| --- | --- |
| [blue.srt](https://github.com/new3-research/zhebang-subtitles/blob/main/001/blue.srt) | 画面下方带深蓝描边的折棒解说 |
| [white.srt](https://github.com/new3-research/zhebang-subtitles/blob/main/001/white.srt) | 剪辑中可见的白色原片字幕，含对白、旁白和部分画面说明 |
| [context.tsv](https://github.com/new3-research/zhebang-subtitles/blob/main/001/context.tsv) | 两轨按开始时间合排，保留起止时间、来源、轨内序号和 B 站定位链接 |

对照稿中两轨可同时出现，静止画面中的一句台词可能覆盖多句解说。相邻两行只是播放顺序。引用时建议记录期号、轨道、开始时间，必要时回看视频。所有 TSV 均使用 UTF-8 编码和制表符分隔，期号请按文本读取。

## 跨期查找

用 Python 3 在仓库根目录检索任意词语。多个词匹配其中一个即可。默认显示命中行及前后各两条，两条轨道的上下文都会保留。

```sh
python3 scripts/search.py 玉玺 传国玺
python3 scripts/search.py -s 原片 -C 4 北大门
python3 scripts/search.py -e 043-044 -E '小沛|南城门|环绕徐州'
```

例如[第 43 期](https://github.com/new3-research/zhebang-subtitles/blob/main/043/context.tsv)中，原片先有[打开南城门](https://www.bilibili.com/video/BV1ujcGeyEr5/?t=79)和[看守徐州北大门](https://www.bilibili.com/video/BV1ujcGeyEr5/?t=379)两处台词。折棒在[回放时](https://www.bilibili.com/video/BV1ujcGeyEr5/?t=403)比较两处方位，接着在[第 44 期片头](https://www.bilibili.com/video/BV1dBche3Eur/?t=20)讲到环绕徐州的圆周运动。区分原话和由原话推得的结论，有助于之后核对每一步推理。

[主题检索示例](https://github.com/new3-research/zhebang-subtitles/blob/main/topics.tsv)只汇集几组关键词命中及邻近台词，方便试读。分集资料保留其他话题，所有字幕都可独立检索。主题标签不代表剧情事实或已验证的结论。

## 识别与校对

本库是硬字幕 OCR 初稿。录像以每秒 5 帧采样，根据位置、描边颜色和连续帧字形分离两轨，用本机 macOS Vision 识别中文。时间分辨率约为 0.2 秒。快速闪现的字、离开常规字幕区的内容、被遮挡的字和相似人名可能漏识、误识或重复。未以语音补写缺失内容。

[校对记录](https://github.com/new3-research/zhebang-subtitles/blob/main/corrections.tsv)保留抽查时的 OCR 原值与画面核对结果。校对结果留空表示画面只有背景干扰。原片字幕保留画面用字，包括折棒讨论的错字。

[蓝字笔误表](https://github.com/new3-research/zhebang-subtitles/blob/main/typos.tsv)单独记录能从上下文确认的笔误、画面原字、订正文字及理由。游戏术语、谐音梗、绰号、口语和刻意换字按场景保留，无法确认时不统一替换。例如“苟卡”和“狗卡”在不同期都有出现，“开无双”“主公技”“跳忠”也原样保留。

自动检查覆盖期号、时间顺序、轨道、对照稿和定位链接，不能替代逐字校对。

```sh
python3 scripts/check.py
python3 scripts/topics.py
```

## 本地重建

已有字幕的检索和检查只用 Python 标准库。重建还需要 macOS、Xcode 命令行工具、FFmpeg、Python 3.9 以上版本及 Pillow。视频、裁图、应用缓存均位于 Git 忽略的 `.cache/`。下面的命令示范从空缓存重建某一期。

```sh
mkdir -p .cache
c++ -std=c++17 -O3 scripts/tracks.cpp -o .cache/tracks
swiftc -O -module-cache-path .cache/swift-cache scripts/vision.swift -o .cache/vision
python3 scripts/fetch.py 001
python3 scripts/segment.py --consume 001
python3 scripts/recognize.py 001
python3 scripts/check.py 001
```

下载器跳过已有对照稿的期次。分轨成功后 `--consume` 释放该期的临时视频。校对表按照期号、轨道、毫秒时间和原识别文字匹配，避免把修订套到其他行。若本机还保留识别缓存，可用 `python3 scripts/recognize.py --rewrite 001` 应用新的校对记录。不同 Vision 版本及预处理参数可能产生不同的识别结果。

## 后续分批建模

- [跨期推论与反例](Zhebang/Readings.lean)　071 哀兵人数判定，199 与 247 耳语和三人会谈，285–287 祁山、五丈原、陈仓相邻猜想。
- [人物兼职](Zhebang/Casting.lean)　孙乾跨阵营打工、简雍代演、唐小虎转正与兼职。
- [行军速度](Zhebang/Pace.lean)　日行三百里、荆州加成、星夜赶路和传送门的区别。

- [时空与布景](Zhebang/SpaceTime.lean)　046 徐州与孙策时钟，123 两岸季节同步，259 渭水切换，re08 传送门与板块漂移猜想，054 香炉定律。时钟以徐州日采样，一年天数可调。季节同步并不保证此后等速，同一布景也可以代表两个地点。
- [天意与人物](Zhebang/Fate.lean)　161、169、171 江东轮班与共同掌权，174、217 都督的权限和代价，203、219 临终感知与风险，233 抗性与复仇豁免，228 女婿契约，199、206、226、248 现场声音与世界公告，236、267 责任和功劳归属。概率用可能发生和可能不发生两个分支表示，未估算数值。
- [周目与历史节点](Zhebang/Cycles.lean)　re01–04 衔尾蛇、记忆碎片、十八路诸侯、天意傀儡、玉玺、桃园咒文；230 刘协禅位前保护；200 庞统的世界线修正与哀兵连锁；275 和 re03 天意之雨的强版与免疫猜想。三个阶段仅为简化采样。
- [地域与效果](Zhebang/Regions.lean)　211、213、214、218、269 汉中禁魔领域。只在普通 ELO 与汉中规则二选一时，胜负保持才足以反推领域生效。四连败与汉中规则相容，不能由此认定剧中只有这一种解释。另有 071 徐州保护，245 夷陵结界与投影，244、248、264 火免传承与镇魂曲，271、272 光学隐身和角色刷新。
- [身份与资源转换](Zhebang/Conversion.lean)　039、060、064、209 荀彧忠反切换与最终定格，048 身份牌互换，138 事不过三的天数和年数版本，210、211、269、282、283 正逆炼成、兵符兑换和魏国复活术。正向和逆向都存在并不保证库存还原，恰好等额返还时才成立。289 的权限归属仍按猜想保留。
- [人物技能与叙事](Zhebang/Narrative.lean)　255、256 孙权锁定技祸首，211、263 天意小纸条，111、256 诚实大厅与群众附和的冲突，072 提酒忘事，051、081、254 无缝衔接与时间删除，070 制式大营，106、183、283 龙套哥与专属触发者，034 光合作用马，008、re08 半人马华雄，068 星夜限制。叙事层的同一张脸或同一镜头不决定阵营。
- [延迟结算与例外](Zhebang/Settlement.lean)　111、134、218 区分第三次与第四次保底；247、261、270、274 哀兵叠层与汉中禁魔；283 双方状态判定；014、093、236、260、264 “生死不明，那就是死了”按临时判断处理；126、236、256 不同仇恨归属条件若同时成立，单一目标解释可能冲突。
- [传送网络](Zhebang/Network.lean)　181、182 西凉权限与授权假说，231 荆州核心门，262 街亭枢纽，191 传送点多人刷新，153、186 星夜加成，re08 空间扭曲。街亭是唯一获准入口时，失去街亭才足以推出所有出口都不可达。投影回早期三地点地图后仍满足原有公理。
- [天意与因果](Zhebang/Providence.lean)　043、276、290 先定结果再修正过程，228、229 玉玺接触与消耗，196、206 精神和寿命的独立抗性，157、233、236 从同生共死到阈值结算与复仇豁免，275、290 保护期终点。玉玺可用次数上界以单次至少消耗一单位且不补充为前提。
- [江东与轮回残影](Zhebang/Echoes.lean)　110、113、129、156、171 江东时间偏移与速率，237、241–243、266 地域限制与程普续命，046–047 祖茂复活，239 墓前制衡。re02 的轮回性格、下线休息、成语提前与个人任务分别建模。其中个人任务脱身是折棒在 13:26 明确归给观众的猜想。
- [人物技能](Zhebang/Characters.lean)　005 标袁绍与界袁绍，091 换皮，215、219、220 周仓双开，115、145 鲁肃老实人光环，121、126、127 千里眼与顺风耳，034、139 薛定谔式评价，151、164、244 笑后变脸、义绝、入住与孙权被动，287 金身无敌。将这些当成按场景启用的解释，不推断游戏原版规则。
- [天意信号](Zhebang/Signals.lean)　063、095 关键节点收束；162、163、166 箫声只作信号，允许中途违背；284、285 大魏合唱团的仪式假说；290、re04 化身与傀儡；259、260、re04 言灵与蛐蛐心灵相通；234 “天意侵蚀现实”指虚构剧情被当真转述。
- [被检验的说法与反问](Zhebang/Claims.lean)　048、232 郭嘉的天子贬值论与折棒的外推，031、239 被折棒质疑的坐观成败论，076 袁绍采纳最新意见，034、075、076 转职与自动跟随，268 陈仓耐久倒计时，260、270、275 双城、帅旗与野生中立角色猜想。这些前提相互独立，尤其不能把反问当作折棒认可的事实。
- [体质与代演](Zhebang/Traits.lean)　215、219 按实际出场者分摊折损，249、289、re01 外貌年龄与历年，043、122 汉末金刚狼，018、047 孙坚与玉玺降智光环，204、209 游戏化的补丁与血条颜色。折损按镜头计一单位是建模约定。
- [天意道具与三足支撑](Zhebang/Relics.lean)　149–150 赵范伪人与印绶，162 玉箫沟通阴阳，re02、re03 公示与专属声效，236 虚构酒类道具的加成，196–197 鲁肃短暂恢复，169 锦囊与天意干预，239–240 三足与关键节点。折棒限定的版本允许节点之后统一。
- [虚空诸侯](Zhebang/Assembly.lean)　005、007、011、012、047、re02、re08。若十八个身影里恰有刘备、曹操两名来宾，其余一人至多代表一路，则缺额等于二加上重复席位数。两个韩馥的镜头是独立疑点，未假定它必然与 re08 同场。会盟上的反贼标签也不能无条件推广到所有人物的所有时期。
- [场景与状态](Zhebang/Scenes.lean)　038、048、208、re01 长乐宫全国连锁，159、198、200 异次元空间，185、210、225、226 曹植醉酒与七步诗，131、215 曹操闻真假与孙权读信，048、058、166、255 零帧起手与时间长河截断。
- [一气化三清](Zhebang/ThreeGuan.lean)　080、206、221、re07。文关羽孙乾、武关羽周仓是两具常驻化身。文戏至多出现一个关羽形象，下线前必须召回两具常驻化身，临时化身另计。镜头折损模型保留原先只含周仓代演的特例。
