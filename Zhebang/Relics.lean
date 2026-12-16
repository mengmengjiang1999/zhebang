import Zhebang.Signals
namespace Zhebang.Relics

-- #made 149 1452 #loyalCao 149 1538 #branch 149 1548 #root 149 1550
-- #borrow 149 1557 #constraint 149 1601 #recap 150 0007
-- 仅讨论赵范伪人假说。拥有少量天意之力与仍受天意约束可以并存。
structure Replica where
  existsHere : Prop
  signet : Prop
  imperialOrigin : Prop
  loyal : Prop
  borrows : Prop
  bound : Prop

structure Zhao (r : Replica) : Prop where
  needs : r.existsHere → r.signet
  derived : r.signet → r.imperialOrigin
  allegiance : r.existsHere → r.loyal
  power : r.existsHere → r.signet → r.borrows
  limit : r.borrows → r.bound

theorem constrained {r} (h : Zhao r) (e : r.existsHere) :
    r.imperialOrigin ∧ r.loyal ∧ r.borrows ∧ r.bound := by
  have b := h.power e (h.needs e)
  exact ⟨h.derived (h.needs e),h.allegiance e,b,h.limit b⟩

-- #jade 162 0253 #bridge 162 0258 #musicStarts 162 0300 #ghost 162 0301 #symbol
-- 看见亡者、天意在场都不蕴含亡者复活。
structure Vision where
  moment : Signals.Moment
  sees : Prop
  alive : Prop

def Jade (v : Vision) := Signals.Flute v.moment ∧ (v.moment.sound → v.sees)
theorem visionOnly : ∃ v, Jade v ∧ v.moment.sound ∧ v.sees ∧ ¬ v.alive :=
  ⟨⟨⟨True,True,False⟩,True,False⟩,⟨id,id⟩,trivial,trivial,id⟩

-- #public re02 0949 #visible re02 0951 #soundtrack re03 1623 #uniqueSound re03 1625
-- 神器谱公示与专属音效是独立假说。专属按音效一一对应的强读法。
def Registry (seen : Nat → Nat → Prop) (listed : Nat → Prop) :=
  ∀ item, listed item → ∀ viewer, seen viewer item
def Signature (sound : Nat → Nat) := ∀ a b, sound a = sound b → a = b

theorem publicKnowledge {seen listed sound} (h : Registry seen listed)
    (s : Signature sound) {a b} (entry : listed a) (same : sound a = sound b) :
    ∀ i, seen i b := s a b same ▸ h a entry

-- #wineGuard 236 0500 #live 236 0506 #named 236 0508 #better 236 0513
-- 只表示新三虚构道具的效果序，不涉及现实饮酒。
structure Buff where
  plain : Nat
  wine : Nat
  named : Nat
  helps : plain < wine
  stronger : wine < named

theorem stronger (b : Buff) : b.plain + 2 ≤ b.named := by
  have := b.helps
  have := b.stronger
  omega

-- #peak 196 1743 #brief 197 0034 鲁肃短暂恢复并不取消持续侵蚀。
def Rally (peak : Nat → Prop) := ∃ i j, i < j ∧ peak i ∧ ¬ peak j
theorem transient {peak} (h : Rally peak) :
    ¬ ∀ i j, i < j → peak i → peak j := by
  obtain ⟨i,j,t,p,q⟩ := h
  exact fun forever => q (forever i j t p)

-- #pillars 239 0732 #premature 239 0735 #collapse 239 0738
-- #tripod 240 0722 #absolute 240 0723 张昭强版和折棒加上节点限制的读法。
def Tripod (count : Nat → Nat) (intact : Nat → Prop) (cutoff : Nat) :=
  ∀ t, t < cutoff → count t < 3 → ¬ intact t

theorem beforeEnd {c i n} (h : Tripod c i n) {t} (early : t < n) (ok : i t) :
    3 ≤ c t := Nat.le_of_not_lt (fun few => h t early few ok)

theorem unification : ∃ c i, Tripod c i 1 ∧ c 0 = 3 ∧ c 1 = 1 ∧ i 1 := by
  refine ⟨fun t => if t = 0 then 3 else 1,fun _ => True,?_,rfl,rfl,trivial⟩
  intro t ht
  have eq : t = 0 := by omega
  simp [eq]

-- #scheme 169 0302 #normalEnd 169 0343 #intervene 169 0358 #returned 169 0414
-- “一计害三贤”中的常规分支与天意干预分支。
def Bags (fate returns : Prop) := (¬ fate → ¬ returns) ∧ (fate → returns)
theorem intervened {f r} (h : Bags f r) (back : r) : f :=
  Classical.byContradiction (fun no => h.1 no back)

end Zhebang.Relics
