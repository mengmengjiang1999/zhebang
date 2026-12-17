import Std

namespace Zhebang.World

-- #satellite 以徐州为中心，按每转过四分之一圈采样。方位顺序是坐标约定。
inductive Bearing where
  | north | east | south | west
  deriving DecidableEq, Repr

def quarter : Bearing → Bearing
  | .north => .east
  | .east => .south
  | .south => .west
  | .west => .north

inductive Place where
  | highway | wu | xuchang
  deriving DecidableEq

-- 世界状态与折棒公理分开，方便以后替换规则。
structure Model where
  xiaopei : Nat → Bearing
  portal : Place → Place → Prop

structure Laws (w : Model) : Prop where
  orbit : ∀ n, w.xiaopei (n+1) = quarter (w.xiaopei n)
  toWu : w.portal .highway .wu               -- #wuGate
  toXuchang : w.portal .highway .xuchang     -- #xuGate

variable {w : Model}

theorem opposite (h : Laws w) (n : Nat) :
    w.xiaopei (n+2) ≠ w.xiaopei n := by
  rw [h.orbit (n+1), h.orbit n]
  cases w.xiaopei n <;> decide

theorem southToNorth (h : Laws w) (n : Nat) (s : w.xiaopei n = .south) :
    w.xiaopei (n+2) = .north := by
  rw [h.orbit (n+1), h.orbit n, s]
  rfl

theorem returns (h : Laws w) (n : Nat) :
    w.xiaopei (n+4) = w.xiaopei n := by
  rw [h.orbit (n+3), h.orbit (n+2), h.orbit (n+1), h.orbit n]
  cases w.xiaopei n <;> rfl

-- 仅给定入口时，不能用单值函数表示全部出口。
theorem noUniqueExit (h : Laws w) :
    ¬ ∃ f : Place → Place, ∀ a b, w.portal a b → f a = b := by
  rintro ⟨f, hf⟩
  have eq := (hf _ _ h.toWu).symm.trans (hf _ _ h.toXuchang)
  contradiction

-- 构造一个最小实例，检验公理可以同时成立。
def phase : Nat → Bearing
  | 0 => .south
  | n+1 => quarter (phase n)

def minimal : Model where
  xiaopei := phase
  portal a b := a = .highway ∧ (b = .wu ∨ b = .xuchang)

theorem realized : Laws minimal :=
  ⟨fun _ => rfl, ⟨rfl, Or.inl rfl⟩, ⟨rfl, Or.inr rfl⟩⟩

theorem reverseNotForced :
    ¬ ∀ m : Model, Laws m → m.portal .wu .highway := by
  intro h
  have bad : Place.wu = Place.highway := (h minimal realized).1
  contradiction

end Zhebang.World
