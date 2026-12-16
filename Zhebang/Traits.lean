import Zhebang.Providence
import Zhebang.Characters
namespace Zhebang.Traits
open Characters

-- #standAge 215 1728 #excess #rare 219 1200 #burden 219 1203
-- 按出场次数分配抽象折损，每次一单位。此处只比较周仓代演的镜头。
def charge (p : Player) (online : Bool) :=
  if pilot online .guan = p then 1 else 0

def wear (p : Player) : List Bool → Nat
  | [] => 0
  | x::xs => charge p x + wear p xs

theorem splitCost (xs : List Bool) :
    wear .guan xs + wear .zhou xs = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    cases x <;> simp [wear,charge,pilot] <;> omega

theorem substitute (n : Nat) : wear .guan (List.replicate n false) = 0 ∧
    wear .zhou (List.replicate n false) = n := by
  induction n with
  | zero => exact ⟨rfl,rfl⟩
  | succ n ih =>
    simp [List.replicate_succ,wear,charge,pilot,ih.1,ih.2,Nat.add_comm]

-- #young 289 0739 #unchanged 289 0741 #younger 249 0548 #maids re01 0331
-- 外貌年龄独立于历年。静姝与吕范是两种不同观测。
def Normal (look : Nat → Nat) := ∀ y, look y = look 0 + y
theorem abnormal {look : Nat → Nat} {year : Nat} (pos : 0 < year)
    (sameOrYounger : look year ≤ look 0) : ¬ Normal look := by
  intro h
  have := h year
  omega

-- #healing 043 0105 #allHeal 122 0258 #recover 122 0259 #againCao 122 0304
-- “汉末金刚狼”是剧中状态恢复的戏称。未指定真实耗时，也不等同于复活。
inductive Condition | normal | affected | absent deriving DecidableEq
def heal : Condition → Condition
  | .affected => .normal
  | c => c
theorem recovered : heal .affected = .normal ∧ heal .absent ≠ .normal :=
  ⟨rfl,by decide⟩

def Recovery (eligible : Nat → Prop) (state : Nat → Condition → Condition) :=
  ∀ i, eligible i → state i = heal

theorem unchangedAbsence {eligible state i} (h : Recovery eligible state)
    (e : eligible i) : state i .affected = .normal ∧ state i .absent ≠ .normal := by
  rw [h i e]
  exact recovered

-- #sunAura 018 0629 #nearby 018 0630 #confuse 047 0112 #contact 047 0115
-- #drop 047 0117 #touch #ambition 两类降智光环与称帝欲望是不同谓词。
structure Encounter where
  near : Prop
  contact : Providence.Contact
  before : Nat
  after : Nat

def Aura (s : Encounter) := (s.near ∨ s.contact.exposed) → s.after < s.before

theorem sealEffects {s} (a : Aura s) (h : Providence.Influence s.contact)
    (t : s.contact.exposed) (v : s.contact.susceptible) :
    s.after < s.before ∧ s.contact.ambitious :=
  ⟨a (.inr t),h.2 t (h.1 t v)⟩

theorem causeAmbiguous : ∃ s, Aura s ∧ s.after < s.before ∧ ¬ s.contact.exposed :=
  ⟨⟨True,⟨False,False,False,False⟩,1,0⟩,fun _ => by decide,by decide,id⟩

-- #patch 204 0113 #wildAura 204 0110 #color 209 1938 只把补丁、阵营颜色当游戏界面比喻。
def Patch (joined installed : Prop) := joined → ¬ installed
theorem stillInstalled {j i} (h : Patch j i) (present : i) : ¬ j :=
  fun e => h e present

def Colors (render : Bool → Nat) := render true ≠ render false
theorem distinct {render} (h : Colors render) {a b} (e : render a = render b) :
    a = b := by
  cases a <;> cases b
  · rfl
  · exact (h e.symm).elim
  · exact (h e).elim
  · rfl

end Zhebang.Traits
