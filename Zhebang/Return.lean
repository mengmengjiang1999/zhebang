import Zhebang.Echoes
import Zhebang.Relics
import Zhebang.Assembly
import Zhebang.Doctrine

namespace Zhebang.Return
open Providence Cycles

-- #convergence #critical #destined 收束只限制关键节点。
theorem sameEnding {key actual alternate script} (a : Signals.Converges key actual script)
    (b : Signals.Converges key alternate script) {t} (k : key t) :
    actual t = alternate t := (a _ k).trans (b _ k).symm

-- #pollution #goal #rewrite #omit 已污染时先给定结果，再生成过程。
-- 普通分支保留原路径。省略中间环节是可能性，不要求每次都省略。
def render (h : History) (polluted : Bool) (target : Nat) (original : List Nat) :=
  if polluted then h.write target else original

theorem priority (h : History) (target : Nat) (p q : List Nat) :
    h.outcome (render h true target p) = target ∧
    render h true target p = render h true target q ∧ render h false target p = p :=
  ⟨h.realizes _,rfl,rfl⟩

theorem skip (x y z : Nat) : render shortcut true z [x,y] = [z] ∧
    (x ≠ z → shortcut.outcome (render shortcut true z [x,y]) ≠ shortcut.outcome [x,y]) :=
  ⟨rfl,fun e => e.symm⟩

-- #classicSixteen #dao #daoWorld #zone 在给定的世界规则下选择结算，不笼统断言所有失效都源于污染。
def decree (sealedZone : Bool) (a b : Discoveries.Round) :=
  if sealedZone then Regions.Hanzhong a b else Doctrine.Sixteen a b

theorem manifestation (z : Bool) (a b : Discoveries.Round) :
    decree z a b ↔ Regions.Step z a b := by
  cases z
  · exact Doctrine.matchesElo a b
  · exact Iff.rfl

-- #slope #restore 无需胜负规则就能推出固定节点。
theorem fall {p a} (h : Script p a) : p.fall :=
  h.fixedPoint ((Classical.em p.original).imp_right h.fallback)

-- #solid #seal #revive 对“天意实质化”取玉玺承载四项权能的解释。
structure Artifact where
  embodied : Prop
  powers : Power → Prop
def Mandate (s : Artifact) := s.embodied ∧ Seal s.powers

theorem moreThanPuppet {a} (h : Mandate a) :
    a.powers .train ∧ a.powers .revive ∧
      ∃ p, Puppet p ∧ p ≠ a.powers := by
  obtain ⟨p,pu,ns⟩ := teleportInsufficient
  exact ⟨h.2.2.2.1,h.2.2.2.2,p,pu,fun e => ns (e.symm ▸ h.2)⟩

-- #jade #bridge #musicStarts #ghost #flute
theorem flute {v} (h : Relics.Jade v) (played : v.moment.sound) :
    v.moment.present ∧ v.sees := ⟨h.1 played,h.2 played⟩

-- #choral #turn #storm 取合唱扭转原先无雨的片段，持续仪式是保雨条件。
def reversal (choir sustained : Bool) := Signals.Rain choir sustained
theorem downpour : reversal true true = true ∧ reversal false true = false ∧
    reversal true false = false := ⟨rfl,rfl,Signals.stops _⟩

-- #withdraw #aging 司马懿保护期后进入侵蚀期，速率只作相对比较。
def wearAt (cut ordinary fast t : Nat) :=
  if t < cut then ordinary else fast
theorem acceleratedAge (cut ordinary fast : Nat) (f : ordinary < fast)
    {i j} (before : Protected cut i) (after : ¬ Protected cut j) :
    wearAt cut ordinary fast i < wearAt cut ordinary fast j := by
  unfold Protected at *
  simpa [wearAt,before,after] using f

-- #avatarOld #finite #beyond #puppet #mental
def Eunuch (a : Signals.Incarnation) := a.detached
theorem detachedYetLimited (a : Signals.Incarnation) (h : Eunuch a) :
    a.detached ∧ ¬ ∀ i, a.knows i := ⟨h,Signals.limited a⟩

def wangYun (p : Power → Prop) := Puppet p
theorem psychic : ∃ p, wangYun p ∧ p .telepathy ∧ p .teleport ∧ ¬ Seal p := by
  obtain ⟨p,h,n⟩ := teleportInsufficient
  exact ⟨p,h,h.1,h.2,n⟩

-- #peach #twoLines #oath #spoken #ritual 两名参与者分别说出两句，只是必要条件。
inductive Brother | guan | zhang
def Peach (said : Brother → Bool → Prop) (linked : Prop) :=
  ∀ p, Oath (said p false) (said p true) linked
theorem missingLine {said linked} (h : Peach said linked) {p l} (silent : ¬ said p l) :
    ¬ linked := by
  intro bond
  cases l
  · exact silent ((h p) bond).1
  · exact silent ((h p) bond).2

-- #revengeRule #revenge #escape 成功复仇后才考虑这里的豁免路径。
def reckoning (r : Nat → Nat) (limit t : Nat) (won : Prop)
    (outcome : Fate.Trigger → Bool → Prop) (i : Bool) :=
  Due r limit t (won ∧ outcome .revengeWon i)

theorem fork {r limit t won out} (reached : limit ≤ Discoveries.total r t)
    (h : Fate.Possibilities out) (success : won) :
    Fate.Chance (reckoning r limit t won out) := by
  obtain ⟨⟨i,yes⟩,⟨j,no⟩⟩ := h .revengeWon
  exact ⟨⟨j,reached,fun v => no v.2⟩,⟨i,fun d => d.2 ⟨success,yes⟩⟩⟩

theorem noRevenge {r limit t out} (reached : limit ≤ Discoveries.total r t) (i : Bool) :
    reckoning r limit t False out i := ⟨reached,fun v => v.1⟩

-- #snake #finish #restart #endlessLoop #siMa #dong 统一指归司马氏，开局指董卓独霸朝纲。
def step (s : Nat × Stage) := next s.1 s.2

def cycleStart : Nat → Nat × Stage
  | 0 => (0,.opening)
  | k+1 => step (step (step (cycleStart k)))

theorem endless (n : Nat) : cycleStart n = (n,.opening) ∧
    next n .united = cycleStart (n+1) := by
  have all : ∀ k, cycleStart k = (k,.opening) := by
    intro k
    induction k with
    | zero => rfl
    | succ k ih => rw [cycleStart,ih]; rfl
  exact ⟨all n,(all (n+1)).symm⟩

-- #fewKeep #fragment #memory #talk “不多”用保留者少于空白者的强读法。
def retained (r : Run) (i : Nat) : Bool :=
  match r.memoryAt i with | .blank => false | _ => true
def Minority (r : Run) (cast : List Nat) :=
  (cast.filter (retained r)).length < (cast.filter (fun i => !retained r i)).length

theorem memoryExample :
    let r := demo .yuan
    Minority r [0,1,2,3,4] ∧ r.memoryAt 0 = .extensive ∧ r.oracle 0 ∧
    r.memoryAt 1 = .fragments ∧ ¬ r.oracle 1 :=
  ⟨by unfold Minority; decide,rfl,rfl,rfl,by simp [demo]⟩

-- #retained #aware #giveUp #mad 只记录两种示例，不把人物反应限定为两种。
inductive Lead | liu | cao
def response : Lead → Echoes.Reaction
  | .liu => .resign
  | .cao => .frenzy

theorem sameKnowledge {can} (h : Echoes.Reactions can) :
    (∀ p, can .extensive true (response p)) ∧ response .liu ≠ response .cao := by
  constructor
  · intro p
    cases p
    · exact h.1
    · exact h.2
  · decide

-- #offline #rest 只有下线后、下一周目开启前可休息。
def Intermission (exit restart t : Nat) := exit ≤ t ∧ t < restart
theorem breakExists (exit restart : Nat) :
    (∃ t, Intermission exit restart t) ↔ exit < restart := by
  exact ⟨fun ⟨_,a,b⟩ => Nat.lt_of_le_of_lt a b,fun h => ⟨exit,Nat.le_refl _,h⟩⟩

-- #vary #cao #yuan #excluded #node #repair 召集人、曹操是否列席与十八路计数分开。
def assembly (r : Run) (caoMember : Bool) := (correct r, caoMember)
theorem corrected (n : Nat) :
    let r := {demo .yuan with count := n}
    let result := assembly r false
    Canon result.1 ∧ result.1.caller = .yuan ∧ result.2 = false :=
  ⟨rfl,rfl,rfl⟩

end Zhebang.Return
