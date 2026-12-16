import Zhebang.Cycles
namespace Zhebang.Narrative

-- #authority 255 0729 #scapegoat 255 0731 #huoshou 256 0007 #unrelated 256 0009
-- 锁定技祸首只规定有权限时背锅，不要求实际参与。
def Huoshou (on : Nat → Fate.Holder → Prop) (blamed : Nat → Prop) :=
  ∀ t, on t .sun → blamed t
theorem notOnDuty {on blamed t} (h : Huoshou on blamed) (clean : ¬ blamed t) :
    ¬ on t .sun := fun e => clean (h t e)

-- #note 211 0827 #unknown 211 0831 #infer 211 0837 #tip 263 0022
-- 用不同召集人得到相同结果的已有分支，说明仅凭结果无法唯一恢复过程。
theorem noDecoder : ¬ ∃ f : Nat → Cycles.Caller, ∀ r : Cycles.Run,
    Cycles.Canon r → f r.count = r.caller := by
  obtain ⟨a,b,ha,hb,diff,_⟩ := Cycles.branches
  rintro ⟨f,hf⟩
  exact diff (((hf a ha).symm.trans (congrArg f (ha.trans hb.symm))).trans (hf b hb))

-- #truth 111 0027 #plain 256 0124 #honest 256 0130 #wine 072 1653 #forget 072 1655
-- 诚实大厅要求说出真值。群众附和机制要求复述意见。
def Honest (fact : Bool) (say : Bool → Bool) := ∀ p, say p = fact
theorem incompatible {say} (c : Discoveries.Chorus say) (fact : Bool) :
    ¬ Honest fact say := fun h => Discoveries.noFixedReply c ⟨fact,h⟩

def Attention (wine : Bool) (tasks : List Nat) := if wine then [] else tasks
theorem distracted (a b : List Nat) : Attention true a = Attention true b := rfl

-- #appear 051 1040 #sudden 051 1042 #seamless 081 0258 #arrival 081 0305
-- #cut 254 1444 #elapsed 254 1447 镜头相邻，剧情时间仍可相差数天。
structure Cut where
  frame : Nat → Nat
  day : Nat → Nat
def Seamless (c : Cut) := ∀ i, c.frame (i+1) = c.frame i + 1
theorem skippedDays (days : Nat) :
    ∃ c : Cut, Seamless c ∧ c.day 1 = c.day 0 + days :=
  ⟨⟨id,fun i => i*days⟩,fun _ => rfl,by simp⟩

-- #portable 070 0116 #standard 070 0113 #deploy 070 0120
-- #extra 106 0114 #exclusive 183 0631 #trigger 283 1823 #twice 283 1826
-- 复用镜头或演员不等于同一阵营。专属触发者只在两次事件上比较。
def Standard {α : Type} (look : Nat → α) := ∀ i j, look i = look j
theorem noFaction {α : Type} {look : Nat → α} (h : Standard look) :
    ¬ ∃ identify : α → Nat, ∀ i, identify (look i) = i := by
  rintro ⟨f,hf⟩
  have bad := (hf 0).symm.trans ((congrArg f (h 0 1)).trans (hf 1))
  contradiction

def Exclusive (speaker : Bool → Nat) := ∃ actor, ∀ event, speaker event = actor
theorem sameExtra {s} (h : Exclusive s) : s true = s false := by
  obtain ⟨_,e⟩ := h
  exact (e true).trans (e false).symm

-- #photosynthesis 034 0718 #breeding 034 0720 #huaxiong 008 1037
-- #centaur re08 1925 #species re08 1929 区分马、半人马。光合作用是假说。
inductive Species | horse | centaur | human
structure Ecology where
  species : Nat → Species
  feed : Species → Nat
  offspring : Species → Nat
def EcologyLaws (e : Ecology) (hua : Nat) :=
  e.species hua = .centaur ∧ e.feed .horse = 0 ∧ 0 < e.offspring .horse

theorem centaurIndependent : ∃ e, EcologyLaws e 0 ∧ 0 < e.feed .centaur :=
  ⟨⟨fun _ => .centaur,fun s => match s with | .horse => 0 | _ => 1,fun _ => 1⟩,
   ⟨rfl,rfl,by decide⟩,by decide⟩

-- #night 068 0048 #travel 068 0052 #dawn 068 0053
inductive Event | journey | execution
def Night (allowed : Event → Prop) := allowed .journey ∧ ¬ allowed .execution
theorem distinction {allowed} (h : Night allowed) : allowed .journey ≠ allowed .execution :=
  fun e => h.2 (e ▸ h.1 : allowed .execution)

end Zhebang.Narrative
