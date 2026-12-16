import Std
namespace Zhebang
-- #clock 等速允许不同的时钟起点，比较的是两次共同事件之间的增量。
namespace Clock
structure Interval where
  startDay : Int
  endDay : Int
def elapsed (i : Interval) := i.endDay - i.startDay

theorem differentRates (x other : Interval) (yearDays : Int)
    (year : 1 < yearDays) (hx : elapsed x = 1) (ho : elapsed other = yearDays) :
    ¬ ∃ offset : Int, other.startDay = x.startDay + offset ∧
                      other.endDay = x.endDay + offset := by
  rintro ⟨d, a, b⟩
  unfold elapsed at hx ho
  omega

-- 只有一次对时，任意两个读数都能用固定偏移解释。
theorem oneReading (x y : Int) : ∃ d, y = x + d := by
  exact ⟨y-x, by omega⟩
end Clock
end Zhebang

namespace Zhebang.SpaceTime

-- #slow 046 0309 #fast 046 0314 #clock 同一个徐州日为采样间隔，年长可变。
structure Rates where
  year : Nat
  sun : Nat
  longYear : 1 < year
  faster : year < sun

theorem diverge (r : Rates) (n : Nat) (hn : 0 < n) :
    n < n * r.year ∧ n * r.year < n * r.sun := by
  exact ⟨by simpa using Nat.mul_lt_mul_of_pos_left r.longYear hn,
    Nat.mul_lt_mul_of_pos_left r.faster hn⟩

-- #banks 123 1215 #spring 123 1217 #winter 123 1223 #sync 123 1228
-- 以季节是否相同表述同步，不规定干预后速率。
inductive Season | spring | winter
structure Banks where
  before : Bool → Season
  after : Bool → Season
  rate : Bool → Nat

def Sync (b : Banks) : Prop :=
  b.before true = .spring ∧ b.before false = .winter ∧ b.after true = b.after false

theorem intervention {b} (h : Sync b) : ∃ side, b.before side ≠ b.after side := by
  by_cases ht : b.before true = b.after true
  · refine ⟨false, fun hf => ?_⟩
    have e := h.2.2
    rw [← ht, ← hf,h.1,h.2.1] at e
    contradiction
  · exact ⟨true, ht⟩

theorem unequalAfter : ∃ b, Sync b ∧ b.rate true ≠ b.rate false := by
  exact ⟨⟨fun s => if s then .spring else .winter, fun _ => .winter,
    fun s => if s then 2 else 1⟩, ⟨rfl,rfl,rfl⟩, by decide⟩

-- #wei 259 2253 #switch 259 2257 猜想。每次切换计一步，河为真。
def Wei (river : Nat → Bool) := ∀ i, river (i+1) = !river i

theorem weiCycle {river} (h : Wei river) (i : Nat) :
    river (i+2) = river i ∧ river (i+1) ≠ river i := by
  rw [h (i+1), h i]
  cases river i <;> decide

-- #frequent re08 1913 #drift re08 1916 #plates re08 1918
-- 仅在采纳频繁开门触发板块漂移的猜想时使用。位置是相对于固定参照物的坐标。
def Drift (busy : Nat → Prop) (pos : Nat → Int) :=
  ∀ i, busy i → pos (i+1) ≠ pos i

theorem fixedExcludesBusy {busy pos} (h : Drift busy pos) (i : Nat)
    (same : pos (i+1) = pos i) : ¬ busy i := fun b => h i b same

-- #camp 054 0100 #angle 054 0101 #incense 054 0103 #corner 054 0106
-- #floor 054 0110 #certain 054 0113 识别复用布景，不能据此锁定剧中地点。
structure Scene where
  corner : Bool
  stairs : Bool
  candles : Bool
  campSet : Bool
  location : Nat

def Signature (s : Scene) := s.corner = true ∧ s.stairs = true ∧ s.candles = true
def Incense (s : Scene) := Signature s → s.campSet = true

theorem reuse : ∃ a b, Incense a ∧ Incense b ∧ Signature a ∧ Signature b ∧
    a.location ≠ b.location := by
  exact ⟨⟨true,true,true,true,0⟩, ⟨true,true,true,true,1⟩, fun _ => rfl,
    fun _ => rfl, ⟨rfl,rfl,rfl⟩, ⟨rfl,rfl,rfl⟩, by decide⟩

end Zhebang.SpaceTime
