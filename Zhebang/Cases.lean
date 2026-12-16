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

-- #halfDay #portal 两种计时口径。半日按六个时辰，使用整数时辰。
namespace Portal
structure Timeline where
  travel : Nat
  event : Nat

def ReadsHalfDay (includesTravel : Bool) (t : Timeline) :=
  (if includesTravel then t.travel + t.event else t.event) = 6

theorem zeroTravelForced (scope : Bool) :
    (∀ t, ReadsHalfDay scope t → 6 ≤ t.event → t.travel = 0) ↔ scope = true := by
  cases scope with
  | false =>
    constructor
    · intro h
      have bad : (1 : Nat) = 0 := h ⟨1,6⟩ rfl (by decide)
      contradiction
    · intro h
      contradiction
  | true =>
    refine ⟨fun _ => rfl, ?_⟩
    intro _ t h he
    change t.travel + t.event = 6 at h
    omega

theorem spareTime : ∃ t, ReadsHalfDay true t ∧ 0 < t.travel :=
  ⟨⟨1,5⟩, rfl, by decide⟩
end Portal

-- #rebel #loyal 只记录两次评价的顺序。二元身份是一个可检验的简化。
namespace XunYu
inductive Role where
  | rebel | loyal
  deriving DecidableEq
open Role

def disagreements (a b : Role) : Nat :=
  (if a = rebel then 0 else 1) + (if b = loyal then 0 else 1)

theorem stableCost (r : Role) : disagreements r r = 1 := by
  cases r <;> rfl

theorem perfectFit (a b : Role) :
    disagreements a b = 0 ↔ a = rebel ∧ b = loyal := by
  cases a <;> cases b <;> decide
end XunYu

-- #nominal #actual 比较同一段对白对名义人数和实际人数的陈述。
namespace Roster
def Matches (listed actual : Nat) := listed = 20000 ∧ actual < 10000

theorem sharpGap :
    (∀ n a, Matches n a → 10001 ≤ n - a) ∧
    (∃ n a, Matches n a ∧ n - a = 10001) := by
  constructor
  · rintro n a ⟨hn,ha⟩
    omega
  · exact ⟨20000,9999,⟨rfl, by decide⟩,rfl⟩
end Roster
end Zhebang
