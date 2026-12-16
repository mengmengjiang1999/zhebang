import Lean
import Zhebang

open Lean

-- 只遍历项目内的定义、定理和投影，避免把共享标准库当成关联。
private partial def dependencies (env : Environment) (decl : Name)
    (seen : NameSet := {}) : NameSet := Id.run do
  if seen.contains decl || !(`Zhebang).isPrefixOf decl then return seen
  let some info := env.find? decl | return seen
  let mut acc := seen.insert decl
  for c in info.type.getUsedConstants do
    acc := dependencies env c acc
  if let some body := info.value? then
    for c in body.getUsedConstants do
      acc := dependencies env c acc
  return acc

run_cmd do
  let env ← getEnv
  let rows := (← IO.FS.readFile "theories/models.tsv").splitOn "\n"
  for line in rows.drop 1 do
    if line.isEmpty then continue
    let [title, decl, proof, _] := line.splitOn "\t" | throwError "格式错误：{line}"
    let d := ("Zhebang." ++ decl).toName
    let p := ("Zhebang." ++ proof).toName
    let some (.thmInfo _) := env.find? p | throwError "未找到定理 {p}"
    unless (dependencies env p).contains d do
      logError m!"{title}：{p} 没有引用 {d}"
