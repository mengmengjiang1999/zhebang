import Std
namespace Zhebang.Timelines

-- #shuClock #shuStart #shuEnd #departure #clockyiling #clockfourteen #extraYears
-- 两套纪年分别登记。六七年的估计不固定成江东通用换算率。
def wolong (shu reference : Nat) := shu = 20 ∧ reference = 222 - 208
theorem wolongGap {s r} (h : wolong s r) : s = r + 6 := by
  unfold wolong at h
  omega

-- #capitalClock #tenCampaigns #startCampaign #sixCampaigns #repeatTen #repeatClock
def north (chengdu limit : Nat) := chengdu = 10 ∧ limit = 6
theorem northGap {c l} (h : north c l) : c = l + 4 := by
  unfold north at h
  omega

-- #sunYears #sunSays #sunClock 依孙乾自报的起点作比较。
def service (claimed elapsed : Nat) := claimed = 23 ∧ elapsed = 35
theorem serviceGap {c e} (h : service c e) : e = c + 12 := by
  unfold service at h
  omega

-- #oneMore #changshaRate #deadline #changshaGuess #fewDays #yearGone
-- 一次是军令到期，一次是猜测跨年。没有给出每天对应几天。
def changsha (extra deadlineDays assumedYears : Nat) :=
  extra = 1 ∧ deadlineDays = 30 ∧ assumedYears = 1
theorem deadlineContext {e d y} (h : changsha e d y) : e < d ∧ y = 1 := by
  unfold changsha at h
  omega

-- #chenLimit #chenWander
def wander (months : Nat) := months ≤ 1
theorem withinMonth {m} (h : wander m) : m < 2 := Nat.lt_succ_of_le h

-- #marchThere #instantReturn #halfDayWin 仅往返行程和击败吕布所用时间，单位为半日。
def xuzhou (outbound back battle : Nat) := outbound < 6 ∧ back = 0 ∧ battle = 1
theorem returnAndBattle {o b t} (h : xuzhou o b t) : b + t = 1 := by
  unfold xuzhou at h
  omega

-- #yuanEstimate #doubleDigits #tenDays 只有等时往返时才平分下界。
def lujiang (outbound back : Nat) := 20 ≤ outbound + back
theorem equalLegs {o b} (h : lujiang o b) (same : o = b) : 10 ≤ o := by
  unfold lujiang at h
  omega

-- #firstEdition #tenToXu 月余仅取整月下界，零头未量化。
def xuchang (firstDays revisedWholeMonths : Nat) := firstDays = 10 ∧ revisedWholeMonths ≥ 1
theorem revisedAtLeastMonth {d m} (h : xuchang d m) : 1 ≤ m := h.2

-- #mailRoute #mailFast #mailRound #mailLater
def dispatch (firstDays : Nat) := firstDays = 2
theorem mailLegs {a b} (h : dispatch (a+b)) (same : a = b) : a = 1 := by
  unfold dispatch at h
  omega

-- #yizhouYears #zhangGuess 仅记录折棒对这两年去向的一种猜测。
def zhang (stay fighting : Nat) := stay = 2 ∧ fighting = stay
theorem assumedYears {s f} (h : zhang s f) : f = 2 := h.2.trans h.1

-- #wuDays #hairWhite #ageGuess
def ageing (years : Nat) := 5 ≤ years ∧ years ≤ 6
theorem possibleYears {y} (h : ageing y) : y = 5 ∨ y = 6 := by
  unfold ageing at h
  omega
end Zhebang.Timelines
