import Zhebang.Settlement
import Zhebang.Pace
import Zhebang.Narrative
import Zhebang.Conversion
import Zhebang.Claims

namespace Zhebang.Doctrine
open Discoveries Settlement Regions

-- #caoBook #sixteen #winProud #proudLoss #lossSad #sadWin #elo
-- #classicSixteen #dao #daoWorld 在天意启用这套规则的片段里按原句顺序解释。
def Sixteen (a b : Round) :=
  (a.win = true → a.proud) ∧ (a.proud → b.win = false) ∧
  (a.win = false → a.sad) ∧ (a.sad → b.win = true)

theorem matchesElo (a b : Round) : Sixteen a b ↔ Elo a b := by
  constructor
  · rintro ⟨v,r,d,w⟩
    exact ⟨d,w,v,r⟩
  · exact fun h => ⟨h.victory,h.reversal,h.defeat,h.rebound⟩

-- #cushion #smallLoss 小、大仅为剧情分级。胜负交替本身不含幅度信息。
structure Episode where
  result : Round
  major : Bool

def Cushion (a b : Episode) :=
  a.result.win = false ∧ a.major = false ∧ b.result.win = true ∧ b.major = true

theorem magnitude {a b : Episode} (law : Sixteen a.result b.result)
    (loss : a.result.win = false) (small : a.major = false) :
    Cushion a b ↔ b.major = true := by
  have h := (matchesElo _ _).mp law
  exact ⟨fun c => c.2.2.2, fun big => ⟨loss,small,h.rebound (h.defeat loss),big⟩⟩

def minorLoss : Episode := ⟨⟨false,True,False⟩,false⟩
def comeback (big : Bool) : Episode := ⟨⟨true,False,True⟩,big⟩

theorem sizeIndependent (big : Bool) :
    Sixteen minorLoss.result (comeback big).result ∧
    (Cushion minorLoss (comeback big) ↔ big = true) := by
  have law : Sixteen minorLoss.result (comeback big).result :=
    ⟨(fun e => by cases e), False.elim, fun _ => trivial, fun _ => rfl⟩
  exact ⟨law,magnitude law rfl rfl⟩

-- #luStack #postpone #stack #opponent #release 以零层为起点，关键场结算后清空。
def release (key : Bool) (s : Stack) := if key then (⟨0,0⟩ : Stack) else s
def held (n : Nat) := add false ⟨0,0⟩ n

theorem deferred (n : Nat) (pos : 0 < n) {win} (h : settle (held n) win) :
    release false (held n) = ⟨n,n⟩ ∧ win = true ∧ release true (held n) = ⟨0,0⟩ := by
  simp [release,held,add,settle] at h ⊢
  exact h pos

-- #zone #limitOff #reverseOff #home #ban
-- 保护失效仅表示允许选中。禁魔局保持胜负，能绕过弱版三次保底。
def homeSelectable (sealedZone : Bool) := sealedZone
theorem cancelled {a b c d} (h : Step true a b) (g : Step true b c) (j : Step true c d)
    (loss : a.win = false) :
    homeSelectable true = true ∧ ¬ Sixteen a b ∧ ¬ ThreeLimit a b c d := by
  refine ⟨rfl, ?_, streak h g j loss⟩
  intro e
  have x := flip ((matchesElo _ _).mp e)
  rw [(locate h).mpr rfl, loss] at x
  contradiction

-- #persistWin #stillProud #persistLoss #stillSad
theorem preserved {a b c} (h : Hanzhong a b) (g : Hanzhong b c) :
    Hanzhong a c :=
  ⟨g.1.trans h.1, fun s => g.2.1 (h.2.1 s), fun p => g.2.2 (h.2.2 p)⟩

-- #dayThree #third #threeLimit #fourth 区分第三天达成与第四次保底。
def dayOrAttempt (arrival objective first : Nat) :=
  arrival = 3 ∧ objective = 3 ∧ Deadline 4 first
theorem differentLimits : dayOrAttempt 3 3 4 ∧ ¬ Deadline 3 4 := by
  unfold dayOrAttempt Deadline
  decide

-- #decideAmbush #ignoreDistance #spawnPoint 只对触发机制的片段量化。
def sceneChange (trigger : Bool) (f : Nat → Nat) (d : Nat) := if trigger then f d else d
theorem fixedFrame {f} (h : Spawn f) (x y : Nat) (ne : x ≠ y) :
    sceneChange true f x = sceneChange true f y ∧
    sceneChange false f x ≠ sceneChange false f y := ⟨samePoint h x y,ne⟩

-- #oldYi #revision #both #resource #loseJing
theorem neitherAlone {m w} (h : Geography w m) :
    ¬ m.endless ⟨true,false⟩ ∧ ¬ m.endless ⟨false,true⟩ := by
  refine ⟨?_,(loseJing h 300).1⟩
  intro e
  have bad : false = true := (h.needsBoth _ e).2
  contradiction

end Zhebang.Doctrine
