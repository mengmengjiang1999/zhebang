import Zhebang.Narrative
import Zhebang.Settlement
namespace Zhebang.Characters

-- #split 005 0029 #standardYuan 005 0034 #limitYuan 005 0037 #skin 091 1351
-- #double 220 0503 #accounts 220 0505 #standIn 219 0404 #uncertain 219 0409
-- #excess 215 1731 #token 220 0509 #reconnect 220 0514
inductive Avatar | standardYuan | limitYuan | zhou | guan deriving DecidableEq
inductive Player | yuan | zhou | guan deriving DecidableEq

def pilot (online : Bool) : Avatar → Player
  | .standardYuan | .limitYuan => .yuan
  | .zhou => .zhou
  | .guan => if online then .guan else .zhou

theorem shared : pilot false .zhou = pilot false .guan ∧
    pilot true .zhou ≠ pilot true .guan ∧
    ∀ online, pilot online .standardYuan = pilot online .limitYuan :=
  ⟨rfl,by decide,fun _ => rfl⟩

def Skin (lead changed : Prop) := changed → lead
theorem supporting {lead changed} (h : Skin lead changed) (extra : ¬ lead) :
    ¬ changed := fun e => extra (h e)

-- 双开与成功变身分开。拿到变身器是必要条件，反复变身侵蚀是假说。
def Transform (token frequent changed eroded : Prop) :=
  (changed → token) ∧ (frequent → eroded)
theorem blocked {a b c d} (h : Transform a b c d) (lost : ¬ a) (clear : ¬ d) :
    ¬ c ∧ ¬ b := ⟨fun x => lost (h.1 x),fun x => clear (h.2 x)⟩

-- #auraSu 115 0614 #around 115 0619 #againSu 145 1940
-- 光环的效果落在周围人的发言，不从中推断鲁肃本人是否诚实。
def Aura (near : Nat → Prop) (facts : Nat → Bool) (reply : Nat → Bool → Bool) :=
  ∀ i, near i → Narrative.Honest (facts i) (reply i)

theorem noChorus {near facts reply i} (h : Aura near facts reply) (n : near i) :
    ¬ Discoveries.Chorus (reply i) :=
  fun c => Narrative.incompatible c (facts i) (h i n)

-- #senses 121 0756 #distant 126 0408 #ma 127 0120 #audience 127 0123
def Perception (see hear : Bool → Prop) := ∀ actor, see actor ∨ hear actor
theorem unequal : ∃ see hear, Perception see hear ∧ hear true ∧ ¬ hear false :=
  ⟨fun _ => True,fun actor => actor = true,fun _ => .inl trivial,rfl,by decide⟩

-- #luCat 034 0654 #rating 034 0659 #zhouCat 139 1226 #high 139 1232 #low 139 1240
-- 两场评价相反时不能用固定数值解释二者，未采用量子力学假设。
def Variable (rating : Nat → Bool) := ∃ a b, rating a ≠ rating b
theorem noConstant {r} (h : Variable r) : ¬ Narrative.Standard r := by
  obtain ⟨a,b,d⟩ := h
  exact fun s => d (s a b)

-- #ha 151 0559 #face 151 0557 #yi 151 0018 #safe 151 0020
-- #household 164 1705 #talent 164 1709 #quan 244 1219 #boostLu 244 1221
-- 单幕被动效果仅在采用对应解释时启用。以“孙权凡战必败”接入叠层模型。
inductive Passive | laughter | yijue | residence | sunQuan
structure Effects where
  changedFace : Prop
  unharmed : Prop
  morePeople : Prop
  lost : Prop
def result (e : Effects) : Passive → Prop
  | .laughter => e.changedFace
  | .yijue => e.unharmed
  | .residence => e.morePeople
  | .sunQuan => e.lost

def Triggers (active : Passive → Prop) (e : Effects) := ∀ p, active p → result e p

def afterRound (s : Settlement.Stack) (loss : Bool) :=
  Settlement.add false s (if loss then 1 else 0)

theorem addsLayer {active e} (h : Triggers active e) (sun : active .sunQuan)
    (s : Settlement.Stack) (loss : Bool) (log : e.lost ↔ loss = true) :
    (afterRound s loss).sad > s.sad := by
  rw [log.mp (h _ sun)]
  exact Nat.lt_succ_self _

-- #full 287 0826 #water 287 0823 #withdraw 火免和金身无敌的强弱。
inductive Effect | fire | water | other deriving DecidableEq
def Full (immune : Effect → Prop) := ∀ x, immune x
theorem partialShield : ∃ immune, immune Effect.fire ∧ immune Effect.water ∧ ¬ Full immune := by
  refine ⟨fun x => x ≠ Effect.other, by decide, by decide, ?_⟩
  exact fun h => h .other rfl

end Zhebang.Characters
