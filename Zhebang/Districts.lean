namespace Zhebang.Districts

inductive Province where
  | yan | yu | ji

-- #xuYan #xuCapital #xuConfirmed #xuAgain 许昌与许都在这组解说中指同一处。
-- #runanMoved #runanJi 折棒对照原著时说的豫州不进入剧中归属。
def xuchang (p : Province) := p = .yan
def runan (p : Province) := p = .ji

theorem capitalNotYu {p} (h : xuchang p) : p ≠ .yu := by
  rw [show p = .yan from h]
  intro e
  cases e

theorem runanNotYu {p} (h : runan p) : p ≠ .yu := by
  rw [show p = .ji from h]
  intro e
  cases e

-- #northRunan #pastRunan #runanRange 里程的两个起点不同。序号只编码沿途先后。
structure Crossing (ferry county capital northLi : Nat) : Prop where
  north : ferry < county
  beyond : county < capital
  distance : northLi = 80

theorem pastFerry {f r c n} (h : Crossing f r c n) : f < c ∧ n = 80 :=
  ⟨Nat.lt_trans h.north h.beyond, h.distance⟩

-- #hybridXu #realXu #eastOfTao #northOfTao 029 的另一种读法，与东海龙王说分开。
def composite (part : Province → Prop) := ∀ p, part p ↔ p = .yan ∨ p = .yu

theorem bothParts {part} (h : composite part) : part .yan ∧ part .yu :=
  ⟨(h _).2 (.inl rfl), (h _).2 (.inr rfl)⟩

-- #peTraffic #pePlace #peOld #peOutside 从两次说法取两个位置，不猜方向或周期。
def membership {Place : Type} (inside : Place → Prop) (earlier historical : Place) :=
  inside earlier ∧ ¬ inside historical

theorem differentSites {Place : Type} {inside : Place → Prop} {a b}
    (h : membership inside a b) : a ≠ b := fun e => h.2 (e ▸ h.1)

-- #xuShield #peShield #twoPasses #twoGates #doubleGate
-- “互为屏障”表示失守会让对方失去屏障，不等于两城同时陷落。
def doubleGate (peLost xuLost peExposed xuExposed : Prop) :=
  (peLost → xuExposed) ∧ (xuLost → peExposed)

theorem mutualShield {a b c d : Prop} (h : doubleGate a b c d) :
    (a ∨ b) → d ∨ c := Or.imp h.1 h.2

-- #yuanMust #caoMay #caoBypass 必须先攻与可以绕开分别记录，不推测城池坐标。
structure Approach (yuanNeedsPe caoNeedsPe caoNeedsXu : Prop) : Prop where
  yuanToXu : yuanNeedsPe
  caoToXu : ¬ caoNeedsPe
  caoToYuan : ¬ caoNeedsXu

theorem distinctApproaches {a b c} (h : Approach a b c) : ¬ (a ↔ b) :=
  fun same => h.caoToXu (same.mp h.yuanToXu)

end Zhebang.Districts
