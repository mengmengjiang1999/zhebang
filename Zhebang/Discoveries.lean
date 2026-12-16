import Zhebang.World

namespace Zhebang.Discoveries

-- 荆益连携与荆州加成共用同一份占领状态。
structure Holding where
  jing : Bool
  yi : Bool

structure MapRules where
  endless : Holding → Prop
  speed : Holding → Nat → Nat

structure Geography (w : World.Model) (m : MapRules) : Prop where
  -- #oldYi #revision #both #resource #loseJing #combo 只取必要条件。
  needsBoth : ∀ s, m.endless s → s.jing = true ∧ s.yi = true
  -- #bonus #increment #base #boost 只计荆州这一项修正。
  movement : ∀ s v, m.speed s v = v + if s.jing then 100 else 0
  -- #oneWay 存在单向门，不指定是哪一条。
  asymmetric : ∃ a b, w.portal a b ∧ ¬ w.portal b a

variable {w : World.Model} {m : MapRules}

theorem loseJing (h : Geography w m) (v : Nat) :
    ¬ m.endless ⟨false,true⟩ ∧
    m.speed ⟨true,true⟩ v = m.speed ⟨false,true⟩ v + 100 := by
  constructor
  · intro e
    have bad : false = true := (h.needsBoth _ e).1
    contradiction
  · simp [h.movement]

theorem noUniversalReturn (h : Geography w m) :
    ¬ ∀ a b, w.portal a b → w.portal b a := by
  obtain ⟨a,b,go,blocked⟩ := h.asymmetric
  exact fun back => blocked (back a b go)

-- 一个兼容旧地图的实例。这里额外允许两州齐备即触发。
def sample : MapRules where
  endless s := s.jing = true ∧ s.yi = true
  speed s v := v + if s.jing then 100 else 0

theorem compatible : World.Laws World.minimal ∧ Geography World.minimal sample ∧
    sample.endless ⟨true,true⟩ ∧ sample.speed ⟨true,true⟩ 300 = 400 := by
  refine ⟨World.realized, ⟨fun _ e => e, fun _ _ => rfl,
    ⟨.highway,.wu,World.realized.toWu,?_⟩⟩, ⟨rfl,rfl⟩,rfl⟩
  intro e
  have bad : World.Place.wu = .highway := e.1
  contradiction

-- #pair #spawn #exception #three #avatar #maybe #count
-- 只描述密谈剧情是否刷新窃听角色。天意参与时不预设结果。
def Whisper (hears : Bool → Nat → Prop) : Prop :=
  ∀ n, hears false n ↔ n = 2

theorem thirdGuest {hears} (h : Whisper hears) :
    hears false 2 ∧ ¬ hears false 3 :=
  ⟨(h 2).mpr rfl, fun e => (by decide : 3 ≠ 2) ((h 3).mp e)⟩

theorem fateUndecided :
    ∃ a b, Whisper a ∧ Whisper b ∧ a true 2 ∧ ¬ b true 2 ∧ b true 3 := by
  refine ⟨fun _ n => n = 2, fun fate n => n = (if fate then 3 else 2),
    fun _ => Iff.rfl, fun _ => Iff.rfl, rfl, ?_, rfl⟩
  decide

-- #firstLaw #grief #elo #pride #reuse 同一方连续两场之间的结算。
structure Round where
  win : Bool
  sad : Prop
  proud : Prop

structure Elo (a b : Round) : Prop where
  defeat : a.win = false → a.sad
  rebound : a.sad → b.win = true
  victory : a.win = true → a.proud
  reversal : a.proud → b.win = false

theorem flip {a b} (h : Elo a b) : b.win = !a.win := by
  cases e : a.win
  · exact h.rebound (h.defeat e)
  · exact h.reversal (h.victory e)

theorem periodTwo {a b c} (h : Elo a b) (k : Elo b c) : c.win = a.win := by
  rw [flip k, flip h, Bool.not_not]

-- #four 以四连败检验强版 ELO，不能把它和 #threeLimit 事不过三混用。
theorem fourLosses {a b c d : Round} (ha : a.win = false) (hb : b.win = false)
    (hc : c.win = false) (hd : d.win = false) :
    ¬ Elo a b ∧ ¬ Elo b c ∧ ¬ Elo c d := by
  have fails : ∀ x y : Round, x.win = false → y.win = false → ¬ Elo x y := by
    intro x y hx hy h
    have bad := flip h
    simp [hx,hy] at bad
  exact ⟨fails _ _ ha hb, fails _ _ hb hc, fails _ _ hc hd⟩

-- “事不过三”在连败情境中的弱读法，只排除第四败。
def ThreeLimit (a b c d : Round) : Prop :=
  a.win = false → b.win = false → c.win = false → d.win = true

theorem eloImpliesLimit {a b c d} (h : Elo a b) : ThreeLimit a b c d := by
  intro ha hb
  have bad := h.rebound (h.defeat ha)
  rw [hb] at bad
  contradiction

theorem limitAllowsThree :
    ∃ a b c d, ThreeLimit a b c d ∧ a.win = false ∧ b.win = false ∧
      c.win = false ∧ ¬ Elo a b := by
  let loss : Round := ⟨false,True,False⟩
  refine ⟨loss,loss,loss,⟨true,False,True⟩,fun _ _ _ => rfl,rfl,rfl,rfl,?_⟩
  exact fun h => (by decide : false ≠ true) (h.rebound (h.defeat rfl))

-- #link #delay #settle #erosion #aging 剩余角色的侵蚀加速。
-- 同一初值下，比较结算后各期的累计增量，无需假设匀速。
def Chain (normal linked : Nat → Nat) : Prop :=
  ∀ t, normal t < linked t

def total (rate : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => total rate n + rate n

theorem accelerated {a b} (h : Chain a b) (n : Nat) :
    total a (n+1) + (n+1) ≤ total b (n+1) := by
  induction n with
  | zero => simp [total]; exact h 0
  | succ n ih =>
    change total a (n+1) + a (n+1) + (n+2) ≤ total b (n+1) + b (n+1)
    have := h (n+1)
    omega

theorem earlierThreshold {a b} (h : Chain a b) (n : Nat) :
    ∃ limit, total a (n+1) < limit ∧ limit ≤ total b (n+1) :=
  ⟨total b (n+1), by have := accelerated h n; omega, Nat.le_refl _⟩

-- #chorus #opinion #agree 群众附和只约束公开发言。
def Chorus (reply : Bool → Bool) : Prop := ∀ p, reply p = p

theorem noFixedReply {reply} (h : Chorus reply) :
    ¬ ∃ answer, ∀ p, reply p = answer := by
  rintro ⟨x,hx⟩
  have bad := (hx true).trans (hx false).symm
  rw [h true, h false] at bad
  contradiction

end Zhebang.Discoveries
