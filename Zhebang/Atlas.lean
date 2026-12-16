import Zhebang.SpaceTime
import Zhebang.Scenes
import Zhebang.Network
import Zhebang.Readings

namespace Zhebang.Atlas
open SpaceTime Network

-- #satelliteGuess #satellite 四个相位恰好遍历一圈，起点未知。
theorem visits {w} (h : World.Laws w) (n : Nat) (b : World.Bearing) :
    ∃ k < 4, w.xiaopei (n+k) = b := by
  suffices b = w.xiaopei n ∨ b = w.xiaopei (n+1) ∨ b = w.xiaopei (n+2) ∨
      b = w.xiaopei (n+3) by
    rcases this with e | e | e | e
    · exact ⟨0, by decide, e.symm⟩
    · exact ⟨1, by decide, e.symm⟩
    · exact ⟨2, by decide, e.symm⟩
    · exact ⟨3, by decide, e.symm⟩
  rw [h.orbit (n+2), h.orbit (n+1), h.orbit n]
  cases w.xiaopei n <;> cases b <;> decide

-- #slow #clock #fast #slowWu 分开孙策与江东的两个叙事时期。
structure Periods extends Rates where
  laterWu : Nat
  moving : 0 < laterWu
  lagging : laterWu < year

theorem changing (p : Periods) (n : Nat) (pos : 0 < n) :
    n < n * p.year ∧ n * p.year < n * p.sun ∧ n * p.laterWu < n * p.year :=
  ⟨(diverge p.toRates n pos).1, (diverge p.toRates n pos).2,
    Nat.mul_lt_mul_of_pos_left p.lagging pos⟩

-- #banks #spring #winter 不同的流速另作前提，不从季节倒推。
def Shores (b : Banks) := b.before true = .spring ∧ b.before false = .winter ∧
  b.rate true ≠ b.rate false

theorem driftApart {b : Banks} (h : Shores b) (n : Nat) (pos : 0 < n) :
    b.before true ≠ b.before false ∧ n * b.rate true ≠ n * b.rate false := by
  refine ⟨by rw [h.1,h.2.1]; intro e; contradiction, ?_⟩
  exact fun eq => h.2.2 (Nat.eq_of_mul_eq_mul_left pos eq)

-- #wuGate #point #connected #oneWay #speedPortal
-- 只在已列节点上表示国道。徐兖通行不预设反向。
inductive Stop | highway | xu | yan | wu | capital deriving DecidableEq
def Roads (edge : Stop → Stop → Prop) :=
  (∀ d, d ≠ .highway → edge .highway d) ∧ edge .xu .yan ∧
  ∃ a b, edge a b ∧ ¬ edge b a

theorem directed :
    ∃ e, Roads e ∧ e .highway .wu ∧ ¬ e .yan .xu ∧ ¬ e .wu .highway := by
  refine ⟨fun a b => a = .highway ∨ (a = .xu ∧ b = .yan), ?_⟩
  exact ⟨⟨fun _ _ => .inl rfl, .inr ⟨rfl,rfl⟩, .xu,.yan,.inr ⟨rfl,rfl⟩,by decide⟩,
    .inl rfl,by decide,by decide⟩

-- #west #master #delegate 把技术领先限制为可达范围不小于其他人，不假设独占。
def Leads (m : Network.Network) (u : User) :=
  ∀ v d, Reach m v d → Reach m u d

theorem sharedLead {m} (h : Charter m) (g : m.grant .sun .highway) :
    Leads m .west ∧ Leads m .sun :=
  ⟨fun _ d _ => (delegated h g d).1, fun _ d _ => (delegated h g d).2⟩

-- #jingHub 核心门至少通往两处。
theorem jingChoices {m} (h : Charter m) {u} (g : m.grant u .jing) :
    ∃ a b, a ≠ b ∧ Reach m u a ∧ Reach m u b := by
  obtain ⟨a,b,ne,x,y⟩ := h.jing
  exact ⟨a,b,ne,⟨_,g,x⟩,⟨_,g,y⟩⟩

-- #hotel #capital 许都只是长乐宫的一个分店。
def InCapital (p : Scenes.Palace) (capital : Nat) := p.branch capital
theorem otherBranch {p : Scenes.Palace} {c} (h : InCapital p c) (event : Nat) :
    ∃ i, i ≠ c ∧ p.mayHost i event ∧ p.mayHost c event := by
  obtain ⟨i,j,a,b,d⟩ := p.chain
  by_cases e : i = c
  · exact ⟨j, e ▸ d.symm, p.universal j b _, p.universal c h _⟩
  · exact ⟨i,e,p.universal i a _,p.universal c h _⟩

-- #incense #corner #incenseScene #floor 插入香炉即作初判，再用台阶和烛台确认。
def candidate (s : SpaceTime.Scene) := s.corner
theorem confirm {s} (h : Incense s) (c : candidate s = true)
    (stairs : s.stairs = true) (candles : s.candles = true) : s.campSet = true :=
  h ⟨c,stairs,candles⟩

-- #standard #portable #campNeeded #campCast #deploy
inductive Tent | packed | deployed (style : Nat) deriving DecidableEq
def pitch (look : Nat → Nat) (army : Nat) (need thrown : Bool) : Tent :=
  if need && thrown then .deployed (look army) else .packed

theorem sameCamp {look} (h : Narrative.Standard look) (a b : Nat) :
    pitch look a true true = pitch look b true true ∧
    pitch look a true false ≠ pitch look b true true := by
  simp [pitch,h a b]

-- #boat #pocket #untargetable 采用船内有异次元空间的读法。
-- 仅对进入该空间的乘客应用不可选中，乘船本身不强制隐身。
inductive Port | jing | jiangdong deriving DecidableEq
structure Voyage where
  passenger : String
  destination : Port
  inside : Bool
def liuVoyage (inside : Bool) : Voyage := ⟨"刘备",.jiangdong,inside⟩
def target (v : Voyage) := Scenes.selectable v.inside false

theorem boatVariants :
    (liuVoyage true).destination = .jiangdong ∧
    (liuVoyage true).passenger = (liuVoyage false).passenger ∧
    target (liuVoyage true) ≠ target (liuVoyage false) := by decide

theorem pocketShield (drunk : Bool) : Scenes.selectable true drunk = false := by
  cases drunk <;> rfl

end Zhebang.Atlas
