import Zhebang.Discoveries

namespace Zhebang.XunYu
-- #rebel #loyal 折棒使用的两种身份牌。
inductive Role where
  | rebel | loyal
  deriving DecidableEq
end Zhebang.XunYu
namespace Zhebang.Conversion
open XunYu XunYu.Role

-- #jump 039 1207 #green 060 1756 #yellow 060 1757 #card 060 1759
-- #half 064 0630 #back 064 0632 #finalCause 209 0006 #lock 209 0008
-- 只采样身份改变事件，不认为每集自动变色。
structure Persona where
  role : Role
  fixedRole : Bool
  deriving DecidableEq

def toggle (p : Persona) : Persona :=
  if p.fixedRole then p else
    ⟨match p.role with | rebel => loyal | loyal => rebel, false⟩

def erode (_ : Persona) : Persona := ⟨loyal,true⟩
def play (p : Persona) : Nat → Persona
  | 0 => p
  | n+1 => toggle (play p n)

theorem observed : let p : Persona := ⟨rebel,false⟩
    (toggle p).role = loyal ∧ toggle (toggle p) = p := ⟨rfl,rfl⟩

theorem locked (p : Persona) (n : Nat) : play (erode p) n = ⟨loyal,true⟩ := by
  induction n with
  | zero => rfl
  | succ n ih => rw [play,ih]; rfl

-- #exchange 048 1820 交换双方身份牌与荀彧单人切换分开。
theorem swapPair (a b : Role) : Prod.swap (Prod.swap (a,b)) = (a,b) := rfl

-- #fuel 210 2027 #enough 210 2030 #output 210 2032 #together 211 0240
-- #consume 282 0006 #weak 283 0517 #reverse 269 0138 #pairing 269 0148
-- 以抽象单位计库存，单次代价为正，不假定兑换比例或逆向无损。
structure Alchemy where
  cost : Nat → Nat
  refund : Nat → Nat
  madeQuality : Nat
  eliteQuality : Nat
  consumes : ∀ n, 0 < n → 0 < cost n
  weaker : madeQuality < eliteQuality

def CanMake (a : Alchemy) (stock : Nat → Prop) (n : Nat) :=
  ∃ r, stock r ∧ a.cost n ≤ r

theorem unlimited (a : Alchemy) {m : Discoveries.MapRules} {s : Discoveries.Holding}
    (stock : Nat → Prop) (supply : m.endless s → ∀ n, ∃ r, stock r ∧ n ≤ r)
    (h : m.endless s) (n : Nat) : CanMake a stock n := supply h (a.cost n)

theorem roundTrip (a : Alchemy) (r n : Nat) (enough : a.cost n ≤ r) :
    r - a.cost n + a.refund n = r ↔ a.refund n = a.cost n := by omega

-- #unlimitedWei 282 1953 #scarce 282 1956 #permission 289 1642
-- 复活权限不限次数，资源仍可能有上限。
def Unlimited (available : Nat → Prop) := ∀ n, ∃ k, available k ∧ n ≤ k
theorem separatePools :
    ∃ army food : Nat → Prop, Unlimited army ∧ ¬ Unlimited food := by
  refine ⟨fun _ => True,fun x => x ≤ 1,fun n => ⟨n,trivial,Nat.le_refl _⟩,?_⟩
  intro h
  obtain ⟨k,hk,lo⟩ := h 2
  change k ≤ 1 at hk
  omega

-- #pledge 269 0619 #redeem 269 0620 只对偶数规模解释一半。
theorem halfToken (n : Nat) : (2*n)/2 = n := by omega

-- #threeDays 138 0442 #threeYears 138 0453 三次上限与计量单位无关。
def Capped (active : Nat → Prop) := ∀ n, active n → n ≤ 3
theorem noFourth {active} (h : Capped active) : ¬ active 4 := by
  intro e
  have := h 4 e
  omega

end Zhebang.Conversion
