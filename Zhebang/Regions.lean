import Zhebang.Discoveries
namespace Zhebang.Regions
open Discoveries

-- #zone 213 0549 #ban 214 0007 #limitOff 213 0555 #reverseOff 213 0557
-- #outside 218 0912 #fourth 218 0915 #persistWin 269 1033 #persistLoss 269 1035
-- #stillProud 269 1034 #stillSad 269 1036 #battle 211 0125
-- 将“胜兵必胜、败兵必败”解释为下一次结算保持结果。
def Hanzhong (a b : Round) := b.win = a.win ∧ (a.sad → b.sad) ∧ (a.proud → b.proud)

def Step (sealedZone : Bool) (a b : Round) :=
  if sealedZone then Hanzhong a b else Elo a b

theorem locate {z a b} (h : Step z a b) : b.win = a.win ↔ z = true := by
  cases z
  · have eq := flip (show Elo a b from h)
    rw [eq]
    cases a.win <;> decide
  · exact iff_of_true (show Hanzhong a b from h).1 rfl

theorem streak {a b c d} (ab : Hanzhong a b) (bc : Hanzhong b c)
    (cd : Hanzhong c d) (loss : a.win = false) : ¬ ThreeLimit a b c d := by
  intro h
  have hb := ab.1.trans loss
  have hc := bc.1.trans hb
  have bad := (cd.1.trans hc).symm.trans (h loss hb hc)
  contradiction

theorem possible : ∃ a, Hanzhong a a ∧ a.win = false :=
  ⟨⟨false,True,False⟩,⟨rfl,id,id⟩,rfl⟩

-- #xuzhou 071 0639 #outsideCity 071 0642 #home 213 0601
-- 徐州保护与曹氏无法选中是两种独立效果。
def Shield (inside eliminated : Prop) := inside → ¬ eliminated
theorem mustLeave {inside eliminated} (h : Shield inside eliminated) (e : eliminated) :
    ¬ inside := fun i => h i e

-- #yiling 245 0009 #loop 245 0610 #breakWall 245 0612 #reach 245 0614
-- #project 245 1521 #assemble 245 1525 #slopeImage 245 1527 #passImage 245 1529
structure Barrier where
  brokenWall : Prop
  reached : Prop
  distance : Nat
  progress : Nat
  gate : reached → brokenWall
  trapped : ¬ brokenWall → progress = 0

theorem longDetour : ∃ b : Barrier, b.distance = 2000 ∧ b.progress = 0 ∧ ¬ b.reached :=
  ⟨⟨False,False,2000,0,id,fun _ => rfl⟩,rfl,rfl,id⟩

-- 同一山脉可投影落凤坡与洛阳关。投影标签不唯一确定地点。
def Projection (image : Nat → Bool → Prop) := ∃ i, image i true ∧ image i false
theorem mixed {image} (h : Projection image) :
    ¬ ∃ f : Nat → Bool, ∀ i p, image i p → f i = p := by
  obtain ⟨i,a,b⟩ := h
  rintro ⟨f,hf⟩
  have e := (hf i _ a).symm.trans (hf i _ b)
  contradiction

-- #inherit 244 0159 #aura 248 1536 #immuneFire 248 1539 #music 264 0243
-- 只把传承的火免作为生效状态，小乔镇魂曲是解除效果的猜想。
def Fire (inherited suppressed : Bool) (damage : Nat) :=
  if inherited && !suppressed then 0 else damage

theorem suppression (n : Nat) (hn : 0 < n) : Fire true false n < Fire true true n := hn

-- #cloak 271 0415 #invisible 271 0424 #spawnPoint 272 0118 #ignoreDistance 272 0117
-- 画面中角色刷新位置与出发距离无关，未显示也不蕴含角色不存在。
def Spawn (atDistance : Nat → Nat) := ∃ point, ∀ d, atDistance d = point
theorem samePoint {f} (h : Spawn f) (a b : Nat) : f a = f b := by
  obtain ⟨_,e⟩ := h
  exact (e a).trans (e b).symm

def visible (present cloaked : Bool) := present && !cloaked
theorem hidden : visible true true = visible false false := rfl

end Zhebang.Regions
