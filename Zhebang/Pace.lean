import Zhebang.Network

namespace Zhebang.Pace
open Discoveries

-- #marchBase 131 1426 #normalPace 131 1427 #base #boost
def baseline : Nat := 300

-- #slowExample 064 1526 #turtle 064 1532 #shortTrip 071 1430
-- 064 同屏原片为「每日必须行军一百五十里」，据此读作日行。
theorem scale : 150 * 2 = baseline ∧ 250 < baseline := by decide

variable {w : World.Model} {m : MapRules}

theorem rates (h : Geography w m) (yi : Bool) :
    m.speed ⟨false,yi⟩ baseline = 300 ∧ m.speed ⟨true,yi⟩ baseline = 400 := by
  simp [h.movement, baseline]

-- #caoSpeed 108 0126 #notElite 108 0129 #commonUnit 108 0131
-- 只比较基础值与荆州加成，不推定曹操当时的领地或加速原因。
def caoOrdinary : Nat := 500

theorem beyondJing (h : Geography w m) (s : Holding) :
    m.speed s baseline < caoOrdinary := by
  rw [h.movement]
  unfold baseline caoOrdinary
  split <;> decide

-- #starlight #daylight #nightBonus 星夜只给方向，无法唯一确定数值。
theorem nightRange (penalty : Nat) :
    ∃ a b : Nat, 0 < a ∧ 0 < b ∧ baseline - penalty < baseline + a ∧
      baseline + a < caoOrdinary ∧ caoOrdinary < baseline + b := by
  exact ⟨1, 201, by decide, by decide, Network.fasterAtNight _ _ _ (by decide),
    by decide, by decide⟩

-- #speedPortal 108 0134 瞬移不计为普通日行速度。
inductive Travel | march (rate : Nat) | portal

def daily : Travel → Option Nat
  | .march v => some v
  | .portal => none

theorem separate (v : Nat) : daily .portal ≠ daily (.march v) := by
  simp [daily]

end Zhebang.Pace
