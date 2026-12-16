import Zhebang.Providence
namespace Zhebang.Signals

-- #flute 162 1925 #summon 163 0011 #confirmed 163 1832 #defy 166 0856
-- #symbol 166 0859 #thunder 063 1800 信号不等于强制服从。
structure Moment where
  sound : Prop
  present : Prop
  obey : Prop
def Flute (m : Moment) := m.sound → m.present

theorem defiance : ∃ m, Flute m ∧ m.sound ∧ m.present ∧ ¬ m.obey :=
  ⟨⟨True,True,False⟩,id,trivial,trivial,id⟩

-- #convergence 063 1748 #critical 095 1117 #destined 095 1119
-- 允许中途不服从，收束只要求节点结果与剧本一致。
def Converges (key : Nat → Prop) (actual target : Nat → Nat) :=
  ∀ t, key t → actual t = target t

theorem deviation : ∃ k a b, Converges k a b ∧ a 0 ≠ b 0 ∧ k 1 ∧ a 1 = b 1 := by
  refine ⟨fun t => t = 1,id,fun _ => 1,?_,by decide,rfl,rfl⟩
  intro t ht
  exact ht

-- #ritualWei 284 1854 #choral 285 0028 #turn 285 0034 #storm 285 0036
-- #required 285 0118 #continueRain 285 0130 对仪式是否持续只用布尔状态。
def Rain (choirDone sustained : Bool) := choirDone && sustained
theorem stops (done : Bool) : Rain done false = false := by cases done <;> rfl

-- #avatarOld 290 0932 #finite 290 0935 #beyond 290 0938 #puppet #pause re04 0413
-- 化身可有超然视角但并非全知；傀儡也有不受控制的时段。
structure Incarnation where
  knows : Nat → Prop
  detached : Prop
  limited : ∃ i, ¬ knows i
def Puppet (controlled : Nat → Prop) := ∃ t, ¬ controlled t

theorem limited (a : Incarnation) : ¬ ∀ i, a.knows i := by
  obtain ⟨i,h⟩ := a.limited
  exact fun all => h (all i)

theorem temporary {controlled} (h : Puppet controlled) : ¬ ∀ t, controlled t := by
  obtain ⟨t,ht⟩ := h
  exact fun all => ht (all t)

-- #grantWord 259 1605 #word 260 0026 #cricket re04 1313 #insect re04 1316
-- #mental 角色能力与天意临时授权按角色、时段记录。
inductive Gift | speech | cricket | telepathy deriving DecidableEq
def Temporary (owns : Gift → Nat → Prop) := (∃ t, owns .speech t) ∧ ∃ t, ¬ owns .speech t

theorem independent : ∃ owns, Temporary owns ∧ (∀ t, owns .cricket t) ∧ ¬ owns .telepathy 0 := by
  refine ⟨fun g t => g = .cricket ∨ (g = .speech ∧ t = 1),
    ⟨⟨1,?_⟩,⟨0,?_⟩⟩,fun _ => .inl rfl,?_⟩ <;> decide

-- #spill 234 1717 #retold 234 1722 “天意侵蚀现实”只描述虚构说法被当真转述。
def Spill (fiction retold : Nat → Prop) := ∃ i, fiction i ∧ retold i
theorem notEvidence {fiction retold} (h : Spill fiction retold) :
    ¬ ∀ i, retold i → ¬ fiction i := by
  obtain ⟨i,f,r⟩ := h
  exact fun claim => claim i r f

end Zhebang.Signals
