import Std
namespace Zhebang.LocalTime

-- #xuTick #xuHundreds #talkBrief #waitHours #xuRecap #xuSlower
-- 034、035 只说慢几百倍，保留倍率参数。046 的一年读法另见 SpaceTime.Rates。
def slowXu (inside outside : Nat) :=
  0 < inside ∧ ∃ factor : Nat, 100 ≤ factor ∧ outside = inside * factor

theorem slowerInside {i o} (h : slowXu i o) : i < o := by
  obtain ⟨pos, k, hk, rfl⟩ := h
  simpa using Nat.mul_lt_mul_of_pos_left (show 1 < k by omega) pos

-- #yuanAges #yuanExtra #riverTime #whiteHair #lubuRipple
-- 袁术的年龄差、袁绍的外貌变化是两个独立读数，不把胡须换算成年份。
inductive Yuan where
  | shu | shao

def ageJump (apparent : Yuan → Nat) := apparent .shu = 20 ∧ apparent .shao = 20

theorem sameMagnitude {a} (h : ageJump a) : a .shu = a .shao := h.1.trans h.2.symm

-- #liuSix #liuStill #jingFrozen #xuReference 093 的静止说只涉及两次年龄读数。
def liuBiao (elapsed first last : Nat) := elapsed = 6 ∧ first = 64 ∧ last = 64

theorem noAgeChange {n a b} (h : liuBiao n a b) : a = b ∧ b < a + n := by
  unfold liuBiao at h
  omega

-- #sync #syncMonth #wuSeason #caoWinter #zhouSpring #lunarSync #peachMonth
-- 同步是一次校时，不能据此假设今后一直同速。月份计算采用无闰月读法。
def afterMonths (month span : Nat) := (month - 1 + span) % 12 + 1

theorem peaches : afterMonths 11 3 = 2 := by decide

-- #gateFast #gateDay #gateMonth #gateAgain #wuAbnormal #westAbnormal #bothClocks
-- 保留原话“里面一天外界一个月”的方向。月长作为参数，不预设三十天。
inductive Zone where
  | jiameng | west | wu

def dayForMonth (monthDays : Nat) (outside : Zone → Nat) :=
  1 < monthDays ∧ ∀ z, outside z = monthDays

theorem moreOutside {m d} (h : dayForMonth m d) (z : Zone) : 1 < d z := by
  rw [h.2 z]
  exact h.1

-- #caoOld #caoAges #weiFast #weiYears #liuLooks #unchangedFaces #innerOuter
-- “老了二三十岁的样子”表示外观差异，不是经过的年数。
def ageing (weiOthers liuGenerals : Nat) :=
  20 ≤ weiOthers ∧ weiOthers ≤ 30 ∧ liuGenerals = 0

theorem contrast {w l} (h : ageing w l) : l < w := by
  unfold ageing at h
  omega

-- #liuClock #takeShu #yearGeng 年号相减只度量年份差，不主张已经过去四个整年。
def conquest (localMonths : Nat) (start finish : Nat) :=
  localMonths < 12 ∧ start = 214 ∧ finish = 218

theorem differentScales {m a b} (h : conquest m a b) : m < 12 ∧ b - a = 4 := by
  unfold conquest at h
  omega

-- #fanSiege #fanClocks #fanYears 仅采用反问中的“两年”估计，按每年十二个月比较。
def fancheng (reportedMonths imaginedYears : Nat) :=
  reportedMonths = 2 ∧ imaginedYears = 2

theorem siegeRatio {m y} (h : fancheng m y) : y * 12 = 12 * m := by
  rw [h.1, h.2]

-- #fiveFirst #threeMore #halfMonth #campDifference 半个月取十五天仅作对照。
def yiling (first second claimed : Nat) := first = 5 ∧ second = 3 ∧ claimed = 15

theorem missingDays {a b c} (h : yiling a b c) : a + b + 7 = c := by
  unfold yiling at h
  omega

-- #weiSeason #hotCamp #springNews 记录季节标签，开春降雨是回报内容。
inductive Season where
  | spring | summer

def seasonGap (news camp : Season) := news = .spring ∧ camp = .summer

theorem distinctSeasons {a b} (h : seasonGap a b) : a ≠ b := by
  rw [h.1,h.2]
  intro e
  cases e

end Zhebang.LocalTime
