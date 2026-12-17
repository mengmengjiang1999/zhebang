import Zhebang

open Zhebang.Observations

private def dataRows (path : String) : IO (List String) := do
  let lines := (← IO.FS.readFile path).splitOn "\n"
  return (lines.drop 1).filter (!·.isEmpty)

private def ensure (ok : Bool) (context : String) : IO Unit := do
  unless ok do throw <| IO.userError context

private def checkRegistry : IO Unit := do
  let models ← dataRows "theories/models.tsv"
  let events ← dataRows "observations/events.tsv"
  let details ← dataRows "observations/details.tsv"
  ensure (all.length == events.length && allTheories.length == models.length) "目录数量不符"
  ensure ((all.map (·.id)).eraseDups.length == all.length) "重复观测"
  for t in allTheories, line in models do
    let [title, model, proof, _] := line.splitOn "\t" | throw <| IO.userError line
    ensure (t.title == title && t.model.toString == "Zhebang." ++ model &&
      t.representative.toString == "Zhebang." ++ proof) title
    ensure (!(byTheory title).isEmpty) s!"未覆盖 {title}"
  let originals ← dataRows "theories/originals.tsv"
  let mut citations := 0
  for t in allTheories do
    let excerpts := originals.filterMap fun line =>
      match line.splitOn "\t" with
      | [_, title, ep, start, text] => if title == t.title then some (ep, start, text) else none
      | _ => none
    ensure (!excerpts.isEmpty && excerpts == t.citations.map fun c =>
      (c.source.episode, c.source.videoTime, c.text)) t.title
    citations := citations + excerpts.length
  ensure (citations == originals.length) "蓝字条数不符"
  let mut edges := 0
  for o in all, line in events do
    let [ref, titles, _, summary] := line.splitOn "\t" | throw <| IO.userError line
    let s := o.source
    ensure (ref == s!"{s.episode}:{s.firstLine}-{s.lastLine}" && o.summary == summary &&
      o.id == s!"obs-{s.episode}-{s.firstLine}") ref
    ensure (o.theories.map (·.title) == titles.splitOn "|") ref
    for t in o.theories do
      ensure ((byTheory t.title).any (·.id == o.id)) ref
      ensure ((byModel t.model).any (·.id == o.id)) ref
      edges := edges + 1
    for n in [s.firstLine:s.lastLine+1] do
      ensure ((bySource s.episode n).any (·.id == o.id)) ref
  let categories := [(Category.geography, "地理"), (.time, "时间"), (.march, "行军"),
    (.character, "人物"), (.information, "信息"), (.society, "社会"), (.other, "其他")]
  let mut count := 0
  for (cat, label) in categories do
    let ids := (byCategory cat).map (·.id)
    let rows := details.filterMap fun row =>
      match row.splitOn "\t" with
      | id :: tag :: _ => if tag == label then some id else none
      | _ => none
    let actual := all.flatMap fun o =>
      o.details.filterMap fun r => if r.detail.category == cat then some o.id else none
    ensure (!ids.isEmpty && ids == rows.eraseDups && actual == rows) label
    count := count + rows.length
    IO.println s!"{label} {ids.length} 场 / {rows.length} 项"
  ensure (count == details.length) "未知类别"
  IO.println s!"{all.length} 场 / {count} 项 / {edges} 关联 / {allTheories.length} 条理论 / {citations} 条蓝字"

#eval checkRegistry

-- 抽查数量边界、未知起点、同名定义和转述方位。
#guard marches.any fun (id, m) =>
  id == "obs-037-27" && m.origin.isNone && m.destination == some "芒砀山" &&
  m.dailyLi.isNone && (m.distanceLi.any fun d => d.bound == .over && d.value == 500) &&
  m.duration.any (·.unit == .dayNight)
#guard (byModel ``Zhebang.Pace.baseline).any (·.id == "obs-131-342")
#guard !(byTheory "星夜赶路加成").any (·.id == "obs-131-342")
#guard (bySource "043" 196).any fun o => o.details.any fun r =>
  match r.detail with
  | .geography g => r.basis == .commentary && g.place == "小沛" &&
    g.reference == "徐州" && g.bearing == some .south
  | _ => false
