# 新三国梗库

[浏览梗库](index.tsv) · [跨期复用线索](reuses.tsv) · [待核对片段](candidates.tsv)

这里收集《新三国》的台词、表情包与名场面。好笑的台词本身就可以收录。它们不进入 Lean 的证据表或定理计数。同一场戏如果还引出了折棒的世界观猜想，可以另外在[理论库](../theories/sources.tsv)独立论证。

## 两个例子

- **是啊，吃什么**　[012 期 01:47](https://www.bilibili.com/video/BV155mpYUEB4/?t=107) 曹操问袁术“你走了我们吃什么”。折棒追问[袁术是不是兼职大厨](https://www.bilibili.com/video/BV155mpYUEB4/?t=129)，[02:13](https://www.bilibili.com/video/BV155mpYUEB4/?t=133) 众人附和。梗名按常用叫法收录，白字保留识别稿的“吃什么 是啊 是啊”。[236 期](https://www.bilibili.com/video/BV1eeFMzwELk/?t=1226) 这段又被用来引出零食广告。
- **龙虎英雄傲苍穹**　[063 期 01:08](https://www.bilibili.com/video/BV1PSPFe5EzT/?t=68) 从“风从虎 云从龙”接到“龙虎英雄傲苍穹”。[01:21](https://www.bilibili.com/video/BV1PSPFe5EzT/?t=81) 折棒叫出“MC刘备”，笑点在押韵和喊麦的节奏。

## 怎么查

在 GitHub 打开主表即可搜索人物或梗名。也可以从仓库根目录用 Python 3 查询，忽略空格和标点。

```sh
python3 scripts/memes.py 是啊吃什么
python3 scripts/memes.py MC刘备
python3 scripts/memes.py 四轮车
```

主表一行一个梗。梗名和梗点由整理者概括，关键词包括人物和相关术语。白字和蓝字原样取自已有字幕，可能有识别错误。多行白字与时间按顺序用斜线分隔，原片定位从第一行开始。期号对应折棒视频，选取有代表性的片段，不断言全网首发。

复用表收集其他期中出现相同白字片段的位置，可能有回放、广告和无关同句。候选表按“名场面”“名台词”“表情包”等蓝字提示抓取附近白字，可能重复或偏离实际场景。两表都需要人工判断。

## 怎样补录

编辑 [entries.tsv](entries.tsv)，填入梗名、关键词、期号、定位时间（分:秒）、白字片段、蓝字片段和梗点。多段白字用竖线分开。脚本在定位前后 45 秒内按轨道选取最近匹配，更新后请对照视频核查。

```sh
python3 scripts/memes.py
python3 scripts/memes.py --check
```
