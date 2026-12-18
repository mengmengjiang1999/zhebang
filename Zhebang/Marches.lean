import Zhebang.Pace
namespace Zhebang.Marches

-- #wineDistance #halfWatch 半个时辰以下用正分数 n/d 表示，避免取整为零。
def coalition (n d li : Nat) := 0 < n ∧ 2 * n < d ∧ li = 600

theorem rocket {n d li} (h : coalition n d li) : 1200 * n < li * d := by
  rw [h.2.2]
  have := h.2.1
  omega

-- #taoFirst #taoRoute #taoReport #taoFourth #taoNew #taoMore #taoAhead #taoJump
-- #taoLater 第 031 期重画路线另估三千里。以下只比较第 032 期的三次解说。
inductive Reading where
  | threeLords | withLiuBiao | beforeLiuBei

def tao (version : Reading) (days li : Nat) := days = 3 ∧
  match version with
  | .threeLords => li = 4000
  | .withLiuBiao => li = 5000
  | .beforeLiuBei => li > 5000

theorem revisions {a b c} (x : tao .threeLords 3 a) (y : tao .withLiuBiao 3 b)
    (z : tao .beforeLiuBei 3 c) : a < b ∧ b < c := by
  simp [tao] at *
  omega

-- #fastScout #jiScout #scoutReply #scoutThousand #scoutEnough 蓝字估算，不由追及单独推得。
def scout (li : Nat) := li ≥ 1000

theorem scoutComparison {li} (h : scout li) : 2 * Pace.caoOrdinary ≤ li := by
  exact h

-- #ceDays #siegeAfter #fast #sunDistance #sunReference #ceArrival
-- 三天是解说采用的计时口径，换算只做总量比较，不许诺每天匀速。
def sunCe (days li : Nat) (assault : Prop) := days = 3 ∧ li = 800 ∧ assault

theorem sunTotal {d l a} (h : sunCe d l a) :
    250 * d < l ∧ l < Pace.baseline * d ∧ a := by
  rw [h.1, h.2.1]
  exact ⟨by decide, by decide, h.2.2⟩

-- #oneBurst #notEndless #noDouble #noTriple
-- 反例只说明一次奔袭不保证第二天同速，未说实际第二天停军。
def burst (distance : Nat → Nat) := distance 0 = 300

theorem notSustained : ∃ d, burst d ∧ d 0 + d 1 < 600 :=
  ⟨fun i => if i = 0 then 300 else 0, rfl, by decide⟩

-- #noHorseLoss #horseAttack #siegeLoss #soloHorse #zeroMen 限孙策攻庐江的玩笑。
def losses (onRoad inBattle : Nat) := onRoad = 0 ∧ inBattle > 400

theorem horseLoss {r b} (h : losses r b) : r + b = b ∧ r + b > 400 := by
  unfold losses at h
  omega

-- #warmup #wuFatigue #siegeStill
def warmup (weary : Nat → Prop) := ¬ weary 100

theorem freshAtHundred {w} (h : warmup w) : ¬ w 100 := h

-- #slowExample #turtle 同一日行单位下比较军令和折棒的三百里基准。
def orderedLi : Nat := 150

theorem halfBase : orderedLi * 2 = Pace.baseline := rfl

-- #earlyColumn #noonGap #twoWatches #averageQuestion “近百里”取整只为解说示例。
def column (watches li : Nat) := watches = 2 ∧ li = 100

theorem roundedRate {t l} (h : column t l) : l = 50 * t := by
  rw [h.1,h.2]

-- #rebalance #weakHorse #threeFour #caoSpeed 以折棒回顾的三四天计算。
-- “三日内追上”是另一目标，不能当成实际跑完全程的观测。
def laterCavalry (days li : Nat) := (days = 3 ∨ days = 4) ∧ li = 365

theorem belowEarly {d l} (h : laterCavalry d l) : l < d * Pace.caoOrdinary := by
  unfold laterCavalry at h
  unfold Pace.caoOrdinary
  omega

-- #sweatHorse #redThousand #redTransport #redEntry #redReturn
-- 赤兔抵达传送点另作能力标记，不用千里衡量传送距离。
inductive Mount where
  | sweat | red

def rangeLi : Mount → Nat
  | .sweat => 800
  | .red => 1000

theorem redFurther : rangeLi .sweat < rangeLi .red := by decide

-- #guanExpress “多”保留严格下界，不推出每天分别超过四百里。
def guanPing (li days : Nat) := 800 < li ∧ days = 2

theorem aboveFourHundred {l d} (h : guanPing l d) : 400 * d < l := by
  rw [h.2]
  exact h.1

-- #nightFoot #nightHorse 限赵云带来步骑各一万的场景。
def nightParity (infantry cavalry : Nat) := infantry = cavalry

theorem sameNightRange {i c} (h : nightParity i c) (duration : Nat) :
    duration * i = duration * c := congrArg (duration * ·) h

-- #maichengRush #nightPace 不把“快二百里”改成恰好二百里或日行二百里。
def maicheng (li : Nat) := li < 200

theorem shortOfTwoHundred {li} (h : maicheng li) : li ≠ 200 := Nat.ne_of_lt h

-- #valleyTrip #valleyMessenger #eightHours 采用折棒反问中单程两个时辰的假设。
def roundHours (oneWay : Nat) := (oneWay + oneWay) * 2

theorem valleyRoundTrip : roundHours 2 = 8 := rfl

end Zhebang.Marches
