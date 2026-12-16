import Zhebang.Discoveries
import Zhebang.Fate

namespace Zhebang.Readings
open Discoveries

-- #caoGrief 071 0413 #caoRebound 071 0417 #onlyCount 071 0427 #grief
-- 仅描述本段的哀兵判定。保留人数判定函数，不从“几千”猜阈值。
structure Report where
  count : Nat
  cast : List String
  round : Round

def CountOnly (judge : Nat → Prop) (r : Report) := r.round.sad ↔ judge r.count

theorem sameGrief {judge a b} (ha : CountOnly judge a) (hb : CountOnly judge b)
    (eq : a.count = b.count) : a.round.sad ↔ b.round.sad := by
  unfold CountOnly at ha hb
  exact ha.trans (eq ▸ hb.symm : judge a.count ↔ b.round.sad)

theorem sameRebound {judge a b next} (ha : CountOnly judge a) (hb : CountOnly judge b)
    (eq : a.count = b.count) (sad : a.round.sad) (law : Elo b.round next) :
    next.win = true :=
  law.rebound ((sameGrief ha hb eq).mp sad)

-- 即便已知某个大于一的 k 触发，仍有两种只看人数的单调判法在 k-1 处分歧。
theorem unknownCutoff (k : Nat) (pos : 1 < k) :
    ∃ a b : Nat, 0 < a ∧ 0 < b ∧ a ≤ k ∧ b ≤ k ∧ a ≤ k - 1 ∧ ¬ b ≤ k - 1 := by
  exact ⟨k-1, k, by omega, by omega, by omega, by omega, by omega, by omega⟩

-- #pair #plan #pSpy 199 0559 #pWhisper 199 0605 #pCancel 199 0607
-- “负负得正”的一种读法：耳语遮蔽内容。刷新角色与取得内容分开。
-- 两条泄密渠道只限这场戏。普通说话也不假设窃听者一定听清。
structure Scene where
  spawned : Bool → Nat → Prop
  outcome : Fate.Trigger → Bool → Prop
  clear : Prop
  ordinary : Whisper spawned
  chance : Fate.Possibilities outcome

-- 同一个场景同时满足人数规则和公告分支。
theorem possibleScene : Nonempty Scene := by
  refine ⟨⟨fun _ n => n = 2, fun _ i => i = true, True, fun _ => Iff.rfl, ?_⟩⟩
  exact fun _ => ⟨⟨true, rfl⟩, ⟨false, by simp⟩⟩

def Leak (s : Scene) (n : Nat) (soft branch : Bool) :=
  (s.spawned false n ∧ s.clear ∧ soft = false) ∨
  (soft = false ∧ s.outcome .planSpoken branch)

theorem stillSpawned (s : Scene) :
    s.spawned false 2 ∧ ∀ i, ¬ Leak s 2 true i := by
  exact ⟨(thirdGuest s.ordinary).1, by simp [Leak]⟩

-- #three #exception 加到三人只关掉窃听刷新，仍有公告分支。
theorem thirdGuestRisk (s : Scene) :
    ¬ s.spawned false 3 ∧ Fate.Chance (Leak s 3 false) := by
  have off := (thirdGuest s.ordinary).2
  refine ⟨off, ?_⟩
  simpa [Fate.Chance, Leak, off] using s.chance .planSpoken

-- #routeVia 285 1041 #noDirect 286 0725 #jumpThere 286 0719
-- #nearGuess 287 0148 #nearPlaces 287 0150 #touching 287 0153
-- 把“贴在一块儿”弱读为同一片相连区域，强读为三地两两直连。
inductive Place | qi | wuzhang | chen | han deriving DecidableEq

def Cluster (edge : Place → Place → Prop) :=
  (edge .qi .chen ∧ edge .chen .wuzhang) ∨
  (edge .qi .wuzhang ∧ (edge .qi .chen ∨ edge .chen .wuzhang))

def Triangle (edge : Place → Place → Prop) :=
  edge .qi .chen ∧ edge .chen .wuzhang ∧ edge .qi .wuzhang

def ViaHan (edge : Place → Place → Prop) :=
  edge .qi .han ∧ edge .han .wuzhang ∧ ¬ edge .qi .wuzhang

-- 陈仓作中间点只是反例构造，并非字幕指定的路线。
theorem clusterWithoutShortcut :
    ∃ edge, Cluster edge ∧ ViaHan edge ∧ ¬ Triangle edge := by
  refine ⟨fun a b => (a = .chen ∨ a = .han) ≠ (b = .chen ∨ b = .han), ?_⟩
  simp [Cluster, ViaHan, Triangle]

theorem shortcut (edge : Place → Place → Prop) (h : Triangle edge) :
    ¬ ViaHan edge := fun route => route.2.2 h.2.2

end Zhebang.Readings
