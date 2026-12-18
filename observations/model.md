# 从字幕查到 Lean 模型

[按类别浏览](categories.md) · [按理论浏览](README.md) · [史料选段](scenes.md) · [结构化记录](details.tsv)

以第 043 期为例，[打开南城门](scenes.md#obs-043-196)是原片台词。折棒据此追问小沛是否在徐州南面，这条方位记录标为转述。另一段[看守北大门](scenes.md#obs-043-190)保留北面的说法。两段都关联[小沛环徐州运动](../theories/README.md#小沛环徐州运动)，其原话在第 044 期。观测之间可以有分歧，引用只标示关联，不证明某种地理解释成立。

## 七类记录

[类型定义](../Zhebang/Observations/Basic.lean)中，每场至少有一个 Record，可有多个同类或不同类细项。场景依据表示主要来源，细项另记依据。画面取自折棒对镜头的解说，未逐帧复核。

| 类别 | 场次 | 细项 | 主要字段 |
|---|---:|---:|---|
| 地理 | 95 | 100 | 地点、关系、参照地、方位、距离或距离差 |
| 时间 | 68 | 72 | 两件事、先后或对照关系、可选时长 |
| 行军 | 48 | 55 | 主体、状态、起讫点、里程、耗时、日行里数、目的 |
| 人物 | 95 | 102 | 人物、行为、内容，包括解说中的替演辨认 |
| 信息 | 54 | 57 | 传出者、接收者、时点、内容，包括询问和可能外泄的消息 |
| 社会 | 26 | 30 | 主体、关系、对象，包括官职、亲属和组织 |
| 其他 | 30 | 30 | 主体、特征、内容，包括道具、镜头和特殊现象 |

- 数据表用 `-` 表示未知或不适用。Lean 的可选字段用 `none`。人名、地名和事件描述保留文本，方便区别解说外号、角色和集体。
- 数值前的 `>`、`<`、`~` 分别表示大于、小于、约数。时长保留日、夜、昼夜、半日、月、年、时辰。视频时间只用于定位。
- 行军状态区分据报发生、下令、预计和解说质疑。第 037 期的五百多里是路程，第 108 期回顾的日行五百里是速度。没有依据时不换算。
- 每场的 theories 列出关联理论。每个 Theory 带原话 citations、Lean 定义名和代表定理名。按名称区分共用定义的说法。引用关系不自动把剧情当成定理前提。

## 查询示例

在仓库根目录运行 `lake build`，将以下内容保存到一个 Lean 文件，用 `lake env lean 文件名.lean` 执行。

```lean
import Zhebang
open Zhebang.Observations

#eval (bySource "043" 196).map (·.id)
#eval (byTheory "小沛环徐州运动").map (·.id)
#eval (byCategory .march).length
#eval (byModel ``Zhebang.Pace.baseline).map (·.id)
#eval (findObservation "obs-037-27").map (·.details)
#eval (bySource "043" 196).flatMap fun o =>
  o.theories.flatMap fun t => t.citations.map (·.text)
```

[查询函数](../Zhebang/Observations/Query.lean)中的 bySource 接受期号和 context.tsv 的行号（含表头，区间两端均包含）。它查找所选场景的上下文，附近某一句话未必支持整条理论。

## 维护与校验

1. 在 [events.tsv](events.tsv) 维护场景范围与理论名，在 [details.tsv](details.tsv) 按相同编号依次填写细项，同场可写多行。类别对应的字段见 [生成脚本](../scripts/observation_models.py) 中的 SCHEMA。
2. 运行 `python3 scripts/observations.py`、`python3 scripts/originals.py` 和 `python3 scripts/observation_models.py`。最后一项同时生成分类阅读页和 [Lean 登记表](../Zhebang/Observations/Registry.lean)。更改理论映射时也要刷新 models.md。
3. 为三个脚本追加 `--check` 检查生成结果。运行 `lake build`、`lake env lean CheckModels.lean` 和 `lake env lean CheckObservations.lean`，核验声明依赖、分类、史料范围、原话和双向关联。脚本检查来源轨道，台词含义和人物辨认仍需人工复核。
