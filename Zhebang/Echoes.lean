import Zhebang.Cycles
namespace Zhebang.Echoes

-- #eight 110 0648 #ten 113 0842 #local 113 0845 #date 129 0855 #equiv 129 0858
-- #lag 156 0315 #slowWu 171 0509 平移量与流速分开。先检验把近似说法逐字当精确值。
def early (d : Nat) := 8 ≤ d ∧ d ≤ 9
def later (d : Nat) := 7 ≤ d ∧ d ≤ 8
theorem overlap (d : Nat) : early d ∧ later d ↔ d = 8 := by
  unfold early later; omega
theorem calibration (d : Nat) (h : 200 + d = 208) :
    early d ∧ later d ∧ d ≠ 10 := by
  unfold early later; omega

-- #shadow 237 0549 #core 237 0556 #other 237 0557 #erase 237 0559
-- #rider 241 0854 #leave 241 0858 #six 242 0422 #corrected 243 0008
-- #remnant 266 0545 #keyOnly 266 0549 仅针对错位时间线的江东亡灵。
structure Rider where
  abroad : Nat → Prop
  erased : Nat → Prop
  border : ∀ t, abroad t → erased t
  permanent : ∀ i j, i ≤ j → erased i → erased j

theorem noReturn (r : Rider) {i j} (e : r.abroad i) (h : i ≤ j) :
    r.erased j := r.permanent i j h (r.border i e)

theorem sixYears : ∃ r : Rider, (∀ t, t < 6 → ¬ r.erased t) ∧ r.abroad 6 ∧ r.erased 6 :=
  ⟨⟨fun t => 6 ≤ t, fun t => 6 ≤ t, fun _ => id,fun _ _ h e => Nat.le_trans e h⟩,
    fun _ h => Nat.not_le.mpr h,Nat.le_refl _,Nat.le_refl _⟩

-- #viewers re02 1326 #quest re02 1330 #depart re02 1336 #trace re02 1338
-- #nameOnly re02 1342 #jia re02 1407 折棒转述观众猜想，任务完成是脱身的必要条件。
inductive Presence | active | localEcho | nameOnly
structure Quest where
  done : Prop
  escaped : Prop
  next : Presence
  requires : escaped → done
  leaves : escaped → next = .nameOnly

theorem distinct (q : Quest) (e : q.escaped) :
    q.done ∧ q.next ≠ .localEcho := by
  exact ⟨q.requires e,by rw [q.leaves e]; intro bad; contradiction⟩

theorem notSufficient : ∃ q : Quest, q.done ∧ ¬ q.escaped :=
  ⟨⟨True,False,.active,fun _ => trivial,fun h => h.elim⟩,trivial,id⟩

-- #siMa re02 1149 #dong re02 1151 #destiny re02 1158
-- #retained re02 1202 #aware re02 1203 #giveUp re02 1208 #mad re02 1210
-- #offline re02 1227 #rest re02 1230 性格是可能分支，非必然分类。
inductive Reaction | resign | frenzy | other deriving DecidableEq
def Reactions (can : Cycles.Memory → Bool → Reaction → Prop) :=
  can .extensive true .resign ∧ can .extensive true .frenzy

theorem divergence {can} (h : Reactions can) :
    ∃ a b, a ≠ b ∧ can .extensive true a ∧ can .extensive true b :=
  ⟨.resign,.frenzy,by decide,h.1,h.2⟩

def Rest (online resting : Prop) := resting → ¬ online
theorem noBreak {online resting} (h : Rest online resting) (o : online) :
    ¬ resting := fun r => h r o

-- #firstWord re02 1440 #nextWord re02 1444 #earlier re02 1447 #everyone re02 1452
-- “刮目相看”逐周目提前。用每轮提前一个刻度构造实例，时间零为下界。
def debut (initial run : Nat) := initial - run
theorem saturation (i n : Nat) : debut i n = 0 ↔ i ≤ n := by unfold debut; omega

-- #price 046 1350 #sealPrice 047 0003 #zu 047 0006 祖茂个案，不推广为魏国复活条件。
def Revival (paid revived : Prop) := revived → paid
theorem noFreeRevival {paid revived} (h : Revival paid revived) (p : ¬ paid) :
    ¬ revived := fun e => p (h e)

-- #grave 239 0538 #tai 239 0542 #lu 239 0544 #su 239 0545 #zhang 239 0548
-- #zhiheng 239 0550 两次墓前刷新构成长度二的链，尚不足以推断循环。
inductive Guest | tai | lu | zhang deriving DecidableEq
def Visit (f : Guest → Guest) := f .tai = .lu ∧ f .lu = .zhang
theorem twoVisits {f} (h : Visit f) : f (f .tai) ≠ .tai := by
  rw [h.1,h.2]; decide

end Zhebang.Echoes
