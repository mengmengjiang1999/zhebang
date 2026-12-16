import Zhebang.Cycles
namespace Zhebang.Providence
open Discoveries

-- #logic 276 0624 #goal 276 0643 #rewrite 276 0645 #omit 276 0646
-- #perceive 043 0229 #converge 043 0236 #replace 290 1056
-- 天意先指定结果，再从可用过程中挑选实现；可跳过中间环节。
structure History where
  outcome : List Nat → Nat
  write : Nat → List Nat
  realizes : ∀ y, outcome (write y) = y

def repair (h : History) (path : List Nat) := h.write (h.outcome path)

theorem fixedResult (h : History) (path) :
    h.outcome (repair h path) = h.outcome path ∧ repair h (repair h path) = repair h path := by
  simp [repair,h.realizes]

def shortcut : History := ⟨fun xs => xs.headD 0,fun n => [n],fun _ => rfl⟩
theorem omitted (n x : Nat) : repair shortcut [n,x] = [n] ∧
    shortcut.outcome [n,x] = shortcut.outcome [n] := ⟨rfl,rfl⟩

-- #solid 228 1219 #touch 228 1227 #corrupt 228 1229 #ambition 228 1231
-- #spend 228 1244 #halfGone 228 1247 #drained 229 0324
-- 仅对受影响人物启用接触规则。每次特殊操作至少消耗一个单位，不设充值。
structure Contact where
  exposed : Prop
  susceptible : Prop
  eroded : Prop
  ambitious : Prop
def Influence (s : Contact) := (s.exposed → s.susceptible → s.eroded) ∧
  (s.exposed → s.eroded → s.ambitious)

theorem noAmbition {s} (h : Influence s) (touch : s.exposed) (n : ¬ s.ambitious) :
    ¬ s.susceptible := fun v => n (h.2 touch (h.1 touch v))

def Costs (balance : Nat → Nat) (uses : Nat) :=
  ∀ i, i < uses → balance (i+1) < balance i

theorem finiteUses {b n} (h : Costs b n) : b n + n ≤ b 0 := by
  induction n with
  | zero => exact Nat.le_refl _
  | succ n ih =>
    have prev := ih (fun i hi => h i (by omega))
    have last := h n (by omega)
    omega

theorem remaining {b n original} (h : Costs b n) (spent : 2 * b 0 < original) :
    2 * n < original := by
  have := finiteUses h
  omega

-- #dual 196 1335 #mentalGuard 196 1340 #lifeCost 196 1342 #watch 206 2130
-- 同一强度与两项不同抗性比较。按阈值解释鲁肃的差异。
def symptoms (load mind life : Nat) := (mind ≤ load,life ≤ load)
theorem selective {load mind life : Nat} (safe : load < mind) (cost : life ≤ load) :
    ¬ (symptoms load mind life).1 ∧ (symptoms load mind life).2 :=
  ⟨Nat.not_le.mpr safe,cost⟩

-- #earlyLink 157 0046 #sharedFate 157 0619 #thresholdLink 233 1726
-- #exit 233 1729 #revengeRule 236 0409 #escape #delay
-- 新版：从一人离场开始累积，若复仇豁免成功则跳过本次结算。
def Due (rate : Nat → Nat) (limit t : Nat) (exempt : Prop) :=
  limit ≤ total rate t ∧ ¬ exempt

theorem delayed {r limit} (pos : 0 < limit) : ¬ Due r limit 0 False := by
  exact fun e => Nat.not_le.mpr pos e.1

theorem separateTimes {a b} (h : Chain a b) (n : Nat) :
    ∃ limit, ¬ Due a limit (n+1) False ∧ Due b limit (n+1) False ∧
      ¬ Due b limit (n+1) True := by
  obtain ⟨k,lt,le⟩ := earlierThreshold h n
  exact ⟨k,fun e => Nat.not_le.mpr lt e.1,⟨le,id⟩,fun e => e.2 trivial⟩

-- #protect 275 0941 #withdraw 290 0848 #aging 司马懿的保护期以关键节点为界。
def Protected (cut t : Nat) := t < cut
theorem expires (cut : Nat) : ¬ Protected cut cut := Nat.lt_irrefl _

end Zhebang.Providence
