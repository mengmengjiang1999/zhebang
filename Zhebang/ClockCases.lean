import Std
namespace Zhebang.ClockCases

-- #xuDuel #xuSeveral #xuMinutes 第071期对战局的猜测，独立于城内慢钟。
def duel (days minutes : Nat) := days ≥ 2 ∧ minutes = 2
theorem moreInside {d m} (h : duel d m) : d * 1440 > m := by
  unfold duel at h
  omega

-- #yuanPace #shortTrip 以分钟表示不足一天的估计。
def approach (li minutes : Nat) := li = 250 ∧ 0 < minutes ∧ minutes < 1440
theorem withinDay {l m} (h : approach l m) : m < 24 * 60 := h.2.2

-- #zhouLimit #zhouMonth #zhouRate #zhouDue 不对其他场景规定每月天数。
def nanjun (elapsed : Nat) := elapsed ≥ 30
theorem noRemainder {e} (h : nanjun e) : 30 - e = 0 := Nat.sub_eq_zero_of_le h

-- #luHalf #luShort #luRate
def chibi (months shortfall : Nat) :=
  months + shortfall = 6 ∧ 1 ≤ shortfall ∧ shortfall ≤ 2
theorem fourOrFive {m s} (h : chibi m s) : m = 4 ∨ m = 5 := by
  unfold chibi at h
  omega

-- #escapeFast #escapeYesterday #escapeTogether #escapeClock #escapeBefore #escapeDiet
-- 昨天按相邻日次计，不断言逃亡恰好满二十四小时。
def escape (fastingDays rescueGap : Nat) := fastingDays = 2 ∧ rescueGap = 1
theorem distinctCounts {f r} (h : escape f r) : f ≠ r := by
  unfold escape at h
  omega
end Zhebang.ClockCases
