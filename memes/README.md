# 新三国梗库

[按期浏览和跳转视频](catalogue.md) · [白字与蓝字对照](index.tsv) · [复核记录](reviewed.tsv) · [跨期复用线索](reuses.tsv) · [待核对片段](candidates.tsv)

这里收集《新三国》的台词、表情包与名场面。好笑的台词本身就可以收录。它们不进入 Lean 的证据表或定理计数。同一场戏如果还引出了折棒的世界观猜想，可以另外在[理论库](../theories/sources.tsv)独立论证。

## 从台词到梗

- **天子贬值了**　[048 期 06:48](https://www.bilibili.com/video/BV1n5fYYUEw3/?t=408) 郭嘉说袁术称帝后，“主公掌中的天子”也跟着贬值。折棒先问[“天子贬值了？”](https://www.bilibili.com/video/BV1n5fYYUEw3/?t=421)，又接了一句[“你怎么不说天子超发，通货膨胀呢？”](https://www.bilibili.com/video/BV1n5fYYUEw3/?t=459)。[049 期开场](https://www.bilibili.com/video/BV1ybfpYbEqo/?t=3)把它写进上回提要，[232 期 14:47](https://www.bilibili.com/video/BV17vztB6EAF/?t=887)已经直接称为“天子贬值论”。

- **是啊，吃什么**　[012 期 01:47](https://www.bilibili.com/video/BV155mpYUEB4/?t=107) 曹操问袁术“你走了我们吃什么”。折棒追问[袁术是不是兼职大厨](https://www.bilibili.com/video/BV155mpYUEB4/?t=129)，[02:13](https://www.bilibili.com/video/BV155mpYUEB4/?t=133) 众人附和。梗名按常用叫法收录，白字保留识别稿的“吃什么 是啊 是啊”。[236 期](https://www.bilibili.com/video/BV1eeFMzwELk/?t=1226) 这段又被用来引出零食广告。
- **龙虎英雄傲苍穹**　[063 期 01:08](https://www.bilibili.com/video/BV1PSPFe5EzT/?t=68) 从“风从虎 云从龙”接到“龙虎英雄傲苍穹”。[01:21](https://www.bilibili.com/video/BV1PSPFe5EzT/?t=81) 折棒叫出“MC刘备”，笑点在押韵和喊麦的节奏。

## 怎么查

在 GitHub 打开主表即可搜索人物或梗名。也可以从仓库根目录用 Python 3 查询，忽略空格和标点。

```sh
python3 scripts/memes.py 天子贬值论
python3 scripts/memes.py 是啊吃什么
python3 scripts/memes.py MC刘备
python3 scripts/memes.py 四轮车
```

主表一行一个梗。梗名和梗点由整理者概括，关键词包括人物和相关术语。白字和蓝字原样取自已有字幕，可能有识别错误。多行白字与时间按顺序用斜线分隔，原片定位从第一行开始。期号对应折棒视频，选取有代表性的片段，不断言全网首发。

**收录范围**　原片里被折棒吐槽的台词、折棒在解说里起的外号或接的梗都可收录，不要求他说过“名场面”。只在广告中产生的新梗不收，已有梗被用于广告仍保留复用。只有蓝字依据时，白字和原片定位留作“—”，不拿旁边无关的对白凑数。

[复用表](reuses.tsv)在其他期的蓝字和白字中检索梗名、台词片段和[别名](aliases.tsv)。匹配忽略空格与标点，可能包括回放、广告和无关同句，命中行数不能当作独立场景数。

[候选表](candidates.tsv)根据“名台词”“名言”“经典病句”等提示摘录附近白字。[复核记录](reviewed.tsv)按期号、时间与蓝字标明合并到哪个梗，或用 `!` 注明不收录的原因。候选为空只说明当前规则找出的提示已经处理，仍可能漏掉没有提示词的台词。

查漏时优先看原片放过一遍、折棒又慢放的片段。可以比对短时间内重复的白字、相邻台词顺序和两次显示时长。定格讲解也会让字幕停留更久，需结合蓝字判断。

## 怎样补录

**梗点只留一句包袱。** 优先摘折棒的原吐槽，必要时缩短口语，不再解释笑点。例如“冀州早就归于了北方”配“难道冀州以前在南方？”。逐字核对请看主表的“折棒蓝字”与视频定位。

编辑 [entries.tsv](entries.tsv)，填入梗名、关键词、期号、定位时间（分:秒）、白字片段、蓝字片段和梗点。多段白字用竖线按顺序分开，只有解说依据时填“—”。脚本在定位前后 45 秒内选取距离最近且顺序一致的白字组合和最近的蓝字，更新后请对照视频核查。

```sh
python3 scripts/memes.py
python3 scripts/memes.py --check
```
