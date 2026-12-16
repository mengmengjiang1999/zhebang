import Zhebang.Discoveries
namespace Zhebang.Fate

-- #shift 169 2031 #shared 171 0012 #mother 161 0025 #off 169 2034
-- 一个镜头允许多人同时掌权。取当班和下班两个片段，不推定固定周期。
inductive Holder | zhou | lu | mother | sun
def Shifts (on : Nat → Holder → Prop) :=
  on 0 .zhou ∧ on 0 .lu ∧ ¬ on 1 .zhou ∧ on 2 .mother

theorem sharedAndChanging {on} (h : Shifts on) :
    (¬ ∃ f : Nat → Holder, ∀ t p, on t p → p = f t) ∧ on 0 ≠ on 1 := by
  constructor
  · rintro ⟨f,hf⟩
    have e := (hf 0 _ h.1).trans (hf 0 _ h.2.1).symm
    contradiction
  · intro e
    exact h.2.2.1 (e ▸ h.1 : on 1 .zhou)

-- #office 174 0125 #cost 174 0127 #life 174 0130 #vision 217 1223
-- #limited 217 1226 #peek 217 1228 只取东吴四大都督。
inductive Governor | zhou | su | meng | xun
structure Office where
  sees : Governor → Nat → Prop
  erosion : Governor → Nat → Nat
  life : Governor → Nat
  baseline : Governor → Nat

structure Laws (o : Office) : Prop where
  gift : ∀ g, ∃ t, o.sees g t
  intermittent : ∃ g t, ¬ o.sees g t
  price : ∀ g t, 0 < o.erosion g t
  shorter : ∀ g, o.life g < o.baseline g

theorem paysWhileBlind {o} (h : Laws o) :
    ∃ g t, (∃ u, o.sees g u) ∧ ¬ o.sees g t ∧ 0 < o.erosion g t := by
  obtain ⟨g,t,e⟩ := h.intermittent
  exact ⟨g,t,h.gift g,e,h.price g t⟩

-- #near 203 2040 #endRoad 203 2042 #sense 203 2044 #risk 219 1147
-- 用顺序量比较感知和风险，风险增加不等于已经发生。
structure State where
  sense : Nat
  risk : Nat
def Last (a b : State) := a.sense < b.sense ∧ a.risk < b.risk

theorem lastNoLoop {a b} (h : Last a b) : ¬ Last b a :=
  fun k => Nat.lt_asymm h.1 k.1

-- #close 233 1733 #resist 233 1735 #endure 233 1737 #symptoms 240 1202
-- 其他条件相同，抗性越高可承受越久。寿命和精神状态不强制同时变化。
structure Endurance where
  resistance : Nat → Nat
  duration : Nat → Nat
  proximity : ∀ a b, a < b → resistance a < resistance b
  tolerance : ∀ a b, a < b → duration a < duration b

theorem lastsLonger (e : Endurance) {a b} (h : a < b) :
    e.duration (e.resistance a) < e.duration (e.resistance b) :=
  e.tolerance _ _ (e.proximity _ _ h)

-- #revenge 233 1746 #escape 233 1748 #marry 228 1848 #contract 228 1850
-- 用两个可达分支解释“有概率”，不估计概率值。
def Chance (event : Bool → Prop) := (∃ i, event i) ∧ ∃ j, ¬ event j
inductive Trigger | revengeWon | married | planSpoken
def Possibilities (outcome : Trigger → Bool → Prop) := ∀ t, Chance (outcome t)

theorem notGuaranteed {event} (h : Chance event) : ¬ ∀ i, event i := by
  obtain ⟨j,hj⟩ := h.2
  exact fun all => hj (all j)

-- #crowd 206 1942 #silent 206 1944 #loud 248 1212 #plan 199 0602
-- #listener 226 0619 #rhyme 226 0622 #spread 226 0624
-- 分开现场听见、刷新角色、公告传播。人数够多是场景条件，未规定阈值。
structure News where
  crowded : Prop
  heard : Prop
  spawned : Prop
  broadcast : Prop
  known : Prop
def Channels (s : News) :=
  (s.crowded → ¬ s.heard) ∧ (s.broadcast → s.known)

theorem remoteOnly {s} (h : Channels s) (c : s.crowded) (b : s.broadcast) :
    ¬ s.heard ∧ s.known := ⟨h.1 c,h.2 b⟩

theorem separate : ∃ s, Channels s ∧ s.spawned ∧ ¬ s.known :=
  ⟨⟨False,False,True,False,False⟩, ⟨fun x => x.elim, id⟩, trivial, id⟩

-- #general 267 0020 #credit 267 0024 #refuge 236 0541 #blame 236 0545
-- 曹真在任时功劳归大将军。张飞一例把责任归给收留者，单独作条件假说。
def Transfer (award : Nat → Nat) (holder : Nat) := ∀ actor, award actor = holder
theorem attribution {award holder} (h : Transfer award holder) (a b : Nat) :
    award a = award b := (h a).trans (h b).symm

theorem contractOptional {outcome} (h : Possibilities outcome) :
    (∃ i, outcome .married i) ∧ ¬ ∀ i, outcome .married i :=
  ⟨(h .married).1, notGuaranteed (h .married)⟩

theorem chanceModel : Possibilities (fun _ i => i = true) :=
  fun _ => ⟨⟨true,rfl⟩,⟨false,by simp⟩⟩

end Zhebang.Fate
