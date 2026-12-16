import Zhebang.Fate
namespace Zhebang.Cycles

-- #snake re01 0249 #finish re01 0258 #restart re01 0259
-- #fragment re01 0304 #memory re01 0307 #talk re01 0309
-- #vary re02 1808 #cao re02 1809 #yuan re02 1812 #node re02 1817 #repair re02 1824
inductive Stage | opening | alliance | united
inductive Caller | cao | yuan
inductive Memory | blank | fragments | extensive
structure Run where
  caller : Caller
  count : Nat
  memoryAt : Nat → Memory
  oracle : Nat → Prop

def next (n : Nat) : Stage → Nat × Stage
  | .opening => (n,.alliance)
  | .alliance => (n,.united)
  | .united => (n+1,.opening)

def Canon (r : Run) := r.count = 18
def correct (r : Run) : Run := { r with count := 18 }

theorem loop (n : Nat) :
    next (next n .united).1 (next n .united).2 = (n+1,.alliance) := rfl

theorem stable (r : Run) :
    Canon (correct r) ∧ correct (correct r) = correct r ∧
    (correct r).caller = r.caller := ⟨rfl,rfl,rfl⟩

-- 少数人保留大量记忆且能沟通天意。给出三个角色的实例，不假设所有周目比例。
def demo (c : Caller) : Run :=
  ⟨c,18,(fun i => match i with | 0 => .extensive | 1 => .fragments | _ => .blank),
   fun i => i = 0⟩

theorem branches : ∃ a b, Canon a ∧ Canon b ∧ a.caller ≠ b.caller ∧
    b.memoryAt 0 = .extensive ∧ b.oracle 0 ∧ b.memoryAt 1 = .fragments ∧ ¬ b.oracle 1 :=
  ⟨demo .cao,demo .yuan,rfl,rfl, (by intro h; cases h),rfl,rfl,rfl,by simp [demo]⟩

-- #abdicate 230 0112 #slope 200 1735 #horse 200 1635 #neutral 200 1641
-- #restore 200 1642 #liu 200 1654 #victory 200 1655
-- 固定剧情节点，庞统连环解释中用二择一简化分支。连接已有哀兵公理。
structure Plot where
  abdication : Nat
  lastHan : Nat
  original : Prop
  substitute : Prop
  fall : Prop
  horseCurse : Prop
structure Script (p : Plot) (a : Discoveries.Round) : Prop where
  protectedUntil : p.abdication ≤ p.lastHan
  fallback : ¬ p.original → p.substitute
  fixedPoint : p.original ∨ p.substitute → p.fall
  mount : p.fall → p.horseCurse
  grief : p.fall → a.sad

theorem unavoidable {p a b} (h : Script p a) (e : Discoveries.Elo a b) :
    p.fall ∧ p.horseCurse ∧ b.win = true := by
  have f := h.fixedPoint ((Classical.em p.original).imp_right h.fallback)
  exact ⟨f,h.mount f,e.rebound (h.grief f)⟩

-- #oath re04 1113 #spoken re04 1116 #ritual re04 1121
def Oath (lineOne lineTwo linked : Prop) := linked → lineOne ∧ lineTwo
theorem incomplete {a b linked} (h : Oath a b linked) (missing : ¬ a ∨ ¬ b) :
    ¬ linked := fun l => missing.elim (fun m => m (h l).1) (fun m => m (h l).2)

-- #seal re04 0108 #revive re04 0111 #edict re04 0118 #announce re04 0120
-- #puppet re02 0231 #mental re02 0233
inductive Power | mindControl | teleport | train | revive | telepathy
def Seal (has : Power → Prop) := has .mindControl ∧ has .teleport ∧ has .train ∧ has .revive
def Puppet (has : Power → Prop) := has .telepathy ∧ has .teleport

theorem teleportInsufficient : ∃ has, Puppet has ∧ ¬ Seal has := by
  refine ⟨fun p => p = .telepathy ∨ p = .teleport, ⟨.inl rfl,.inr rfl⟩, ?_⟩
  intro h
  cases h.1 with
  | inl e => contradiction
  | inr e => contradiction

theorem decree {s : Fate.News} (h : Fate.Channels s) (stamped : Prop)
    (rule : stamped → s.broadcast) (e : stamped) : s.known := h.2 (rule e)

-- #rain 275 0128 #certainLoss 275 0130 #acid re03 2120 #immune re03 2126
-- re03 的反事实若解释为免疫，就与早期无条件版本冲突。
def Rain (loss : Bool → Prop) := ∀ immune, loss immune
theorem exceptionRequiresRevision {loss} (saved : ¬ loss true) : ¬ Rain loss :=
  fun h => saved (h true)

end Zhebang.Cycles
