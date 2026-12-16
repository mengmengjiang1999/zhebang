import Zhebang.Cast
namespace Zhebang.Abilities
open People

-- 一项能力可有不同解释，按证据键回到角色档案核对类型。
-- #taoRun 032 0446 #diaoJump 055 0013 #diaoGuess 057 0646
-- #zhaoJump 149 1320 #doubleJump 168 1548 #helpJump 169 0106
-- #chuJump 187 0018 #jiangJump 273 0003 #caoGate 258 1506
-- #xuyouEar 082 1140 #ma #jiangSight 284 0542
-- #maChao 188 0824 #chuErode 093 0331 #liErode 277 1132
-- #zhaoGold 148 2041 #jiangFeel 267 0446 #empathy 277 1435
-- #weather 096 1856 #weatherCompare 096 1859 #sharing 279 0751
-- #liuBiao 091 0753 #zhangLiao 052 1025 #chengYu 050 0721
-- #caoRen 140 1635 #huangGai 113 0029 #caiElo 020 0003
-- #xiaoMusic 264 0241 #ganDrink 282 0013
inductive Ability
  | instant | portal | hearing | sight | empathy | shield | erosion | inspiration
  deriving DecidableEq

def evidence : Ability → List String
  | .instant => ["taoRun","diaoJump","diaoGuess","zhaoJump","doubleJump","helpJump",
                 "chuJump","jiangJump"]
  | .portal => ["caoGate","right"]
  | .hearing => ["xuyouEar","ma"]
  | .sight => ["jiangSight"]
  | .empathy => ["jiangFeel","empathy"]
  | .shield => ["zhaoGold","full"]
  | .erosion => ["maChao","chuErode","liErode","excess","aging"]
  | .inspiration => ["sharing","note"]

def cited (p : Profile) (a : Ability) :=
  p.claims.any (fun c => (evidence a).contains c.anchor)

def attributed (p : Profile) (a : Ability) (k : Kind) :=
  p.claims.any (fun c => (evidence a).contains c.anchor && c.kind == k)

-- 瞬移的叙述不能直接推出持有国道权限。未收录某归因也不等于否定。
theorem differentEvidence :
    cited «貂蝉» .instant ∧ ¬ cited «貂蝉» .portal ∧ cited «曹叡» .portal := by decide

theorem temporaryGold :
    attributed «赵云» .shield .observation ∧ attributed «赵云» .instant .conjecture := by decide

theorem pair :
    cited «黄忠» .instant ∧ cited «魏延» .instant ∧
    Cast.linked «黄忠» "helpJump" ∧ Cast.linked «魏延» "helpJump" := by decide

theorem sharedHearing : cited «许攸» .hearing ∧ cited «马谡» .hearing := by decide

theorem multiple : cited «姜维» .instant ∧ cited «姜维» .empathy ∧
    attributed «姜维» .sight .conjecture := by decide

theorem differentReadings : attributed «许褚» .erosion .conjecture ∧
    attributed «司马懿» .erosion .observation := by decide

end Zhebang.Abilities
