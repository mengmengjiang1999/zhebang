import Zhebang.Abilities
import Zhebang.Casting
import Zhebang.Claims
import Zhebang.Signals
import Zhebang.Assembly
import Zhebang.Readings

namespace Zhebang.Ensemble
open People Characters ThreeGuan

-- #split 人均会分身按能力量化，不要求人人在每个镜头都分身。
def CanSplit {Person Form : Type} (owner : Form → Person) :=
  ∀ p, ∃ a b, a ≠ b ∧ owner a = p ∧ owner b = p

theorem possibleForAll (Person : Type) : CanSplit (Prod.fst : Person × Bool → Person) :=
  fun p => ⟨(p,true),(p,false),by simp,rfl,rfl⟩

theorem notUnique {P F : Type} {owner : F → P} (h : CanSplit owner) (p : P) :
    ¬ ∃ unique : F, ∀ f, owner f = p → f = unique := by
  obtain ⟨a,b,d,x,y⟩ := h p
  rintro ⟨u,e⟩
  exact d ((e a x).trans (e b y).symm)

-- #standardYuan #limitYuan 两个起兵地对应不同版本，操作者相同。
inductive Home | bohai | pingyang
def edition : Home → Avatar
  | .bohai => .standardYuan
  | .pingyang => .limitYuan
theorem yuanEditions (online : Bool) :
    edition .bohai ≠ edition .pingyang ∧
    pilot online (edition .bohai) = pilot online (edition .pingyang) :=
  ⟨by decide,rfl⟩

-- #sunQuestion #sunAura #nearby 只限制范围内的角色。
def SunField (group : Profile → Traits.Encounter) :=
  ∀ p, (group p).near → (group p).after < (group p).before
theorem outOfRange {group} (h : SunField group) (p : Profile)
    (same : (group p).after = (group p).before) : ¬ (group p).near := by
  intro n
  have drop := h p n
  rw [same] at drop
  exact Nat.lt_irrefl _ drop

-- #diaoGuess #diaoJump 采用瞬移猜想时允许同一剧情时刻跨地点，不要求开门。
inductive City | xu | xiapi deriving DecidableEq
structure Snapshot where
  place : City
  tick : Nat
def Jump (a b : Snapshot) := a.place ≠ b.place ∧ a.tick = b.tick
theorem diao (t : Nat) :
    Abilities.attributed «貂蝉» .instant .conjecture ∧
    Jump ⟨.xu,t⟩ ⟨.xiapi,t⟩ ∧ ¬ Abilities.cited «貂蝉» .portal :=
  ⟨by decide,⟨by simp,rfl⟩,by decide⟩

-- #rebel #loyal #green #yellow #card #lock 从档案事件回放变色，锁定后不再变。
inductive Tint | green | yellow
def tint (p : Conversion.Persona) : Tint :=
  match p.role with | .rebel => .green | .loyal => .yellow
theorem xun (n : Nat) :
    let start : Conversion.Persona := ⟨.rebel,false⟩
    tint start = .green ∧ tint (Cast.xunEvents "yellow" start) = .yellow ∧
    tint (Cast.xunEvents "back" (Cast.xunEvents "yellow" start)) = .green ∧
    tint (Conversion.play (Cast.replay «荀彧» start) n) = .yellow := by
  exact ⟨rfl,rfl,rfl,congrArg tint (Cast.xunFinal n)⟩

-- #sideJobs #jian #otherJob #xue #civilHuang #weiYan
theorem workRecord :
    (∀ c, c ∈ Casting.bookings «孙乾») ∧
    ("简雍","孙乾") ∈ Casting.credits ∧
    ∀ r ∈ ["东吴伏兵","薛综","文黄忠","魏延"], ("孙乾",r) ∈ Casting.credits := by
  refine ⟨Casting.allThree,Casting.concurrent.1,?_⟩
  simp [Casting.credits]

-- #guanName #knownPair #guanLeaves #notAlone #beforeExit #mergeGuan
def MostlyDoubles (xs : List Form) :=
  cost .«本体» xs < cost .«文关羽» xs + cost .«武关羽» xs

theorem majority {xs} (h : MostlyDoubles xs)
    (usual : ∀ f ∈ xs, f = .«本体» ∨ regular f = true) :
    2 * cost .«本体» xs < xs.length := by
  have total := accounted xs usual
  unfold MostlyDoubles at h
  omega

-- #twoForms #recallBoth 常驻身份与最后一次合体相连。
theorem reunion {s t} (h : Law s) (e : s.exitAt t) :
    identity .«文关羽» = some "孙乾" ∧ identity .«武关羽» = some "周仓" ∧
    (∀ p ∈ [«孙乾», «周仓»], ∃ f i, Cast.performer f = some p ∧ i < t ∧ s.recalled f i) :=
  ⟨rfl,rfl,Cast.namedReturn h e⟩

-- #otherForm #notCivil #notMartial 不把另一化身认作常驻或本体。
def Other (f : Form) := f ≠ .«本体» ∧ f ≠ .«文关羽» ∧ f ≠ .«武关羽»
theorem guest {f} (h : Other f) : ∃ n, f = .«临时» n ∧ identity f = none := by
  cases f <;> simp_all [Other,identity]

-- #rare #burden 本体缺席时折损由两位代演者承担。
theorem substitutes {xs : List Form} (h : ∀ f ∈ xs, regular f = true) :
    cost .«文关羽» xs + cost .«武关羽» xs = xs.length := by
  have total := accounted xs (fun f m => .inr (h f m))
  have absent : Form.«本体» ∉ xs := fun m => Bool.noConfusion (h _ m)
  have z : cost .«本体» xs = 0 := List.count_eq_zero_of_not_mem absent
  omega

-- #auto #follow 位置同步使跟随者在同一步换地点，不要求职业同步。
theorem miFang {liu mi} (h : Claims.Follow liu mi) (t : Nat) :
    mi.place t ≠ mi.place (t+1) ↔ liu.place t ≠ liu.place (t+1) := by
  rw [h t,h (t+1)]

-- #ha #face
theorem laugh {active e} (h : Triggers active e) (a : active .laughter) :
    e.changedFace := h .laughter a

-- #suHonest #suOpen #auraSu #around 约束听众，不判定发起人自身品格。
def SuField (enabled : Bool) (near : Nat → Prop) (facts : Nat → Bool)
    (say : Nat → Bool → Bool) := enabled = true → Aura near facts say
theorem candor {near facts say i} (h : SuField true near facts say) (n : near i) :
    (∀ p, say i p = facts i) ∧ ¬ Discoveries.Chorus (say i) :=
  ⟨h rfl i n,noChorus (h rfl) n⟩

-- #xuyouEar #senses #jiangSight 以能感知的最远距离解释称号，单位仅在戏中使用。
structure Senses where
  vision : Nat
  hearing : Nat
def perceptive (s : Senses) := 1000 ≤ s.vision ∨ 1000 ≤ s.hearing
def audible (s : Senses) (d : Nat) := d ≤ s.hearing
theorem xuYou {s} (ear : 1000 ≤ s.hearing) {d} (inRange : d ≤ 1000) :
    Abilities.cited «许攸» .hearing ∧ audible s d :=
  ⟨by decide,Nat.le_trans inRange ear⟩
theorem jiangWei {s} (h : perceptive s) (hundred : 100 ≤ s.vision) :
    1000 ≤ s.vision ∨ (100 ≤ s.vision ∧ audible s 1000) :=
  h.imp_right (fun ear => ⟨hundred,ear⟩)

-- #sunPassive #authority #scapegoat #huoshou 权限是充分条件。下班后是否背锅仍不确定。
def duty (n : Nat) (p : Fate.Holder) :=
  match p with
  | .zhou | .lu => n = 0
  | .sun => n = 1
  | .mother => n = 2

theorem rotation : Fate.Shifts duty ∧
    (∀ blame, Narrative.Huoshou duty blame → blame 1) ∧
    (∀ off : Prop, ∃ blame, Narrative.Huoshou duty blame ∧ (blame 0 ↔ off)) := by
  refine ⟨⟨rfl,rfl,by simp [duty],rfl⟩,fun _ h => h 1 rfl,?_⟩
  intro off
  exact ⟨fun n => n = 1 ∨ off,fun _ on => .inl on,by simp⟩

-- #office #cost #life
theorem price {o} (h : Fate.Laws o) (g : Fate.Governor) :
    (∀ t, 0 < o.erosion g t) ∧ o.life g < o.baseline g := ⟨h.price g,h.shorter g⟩

-- #cricket #insect 把虫看到的消息传给陈宫，不假设虫能知道所有事实。
def Cricket (observed received : Nat → Prop) := ∀ i, observed i → received i
theorem relay {seen heard i} (h : Cricket seen heard) (missing : ¬ heard i) :
    ¬ seen i := fun e => missing (h i e)

-- #wine #forget
theorem forgotten (tasks : List Nat) :
    Narrative.Attention true tasks = [] ∧ Narrative.Attention false tasks = tasks := ⟨rfl,rfl⟩

-- #centaur #species #photosynthesis #breeding 光合作用取剧中含义：
-- 马能靠光维持，无需粮食并有自繁殖能力。半人马单列，不自动继承。
structure Pasture extends Narrative.Ecology where
  lightFed : Narrative.Species → Prop
  powered : lightFed .horse
  effect : ∀ s, lightFed s → feed s = 0 ∧ 0 < offspring s

theorem horseRule (p : Pasture) {hua} (h : p.species hua = .centaur) :
    Narrative.EcologyLaws p.toEcology hua :=
  ⟨h,p.effect _ p.powered⟩

theorem centaurModel : ∃ p : Pasture, Narrative.EcologyLaws p.toEcology 0 ∧
    ¬ p.lightFed .centaur ∧ 0 < p.feed .centaur := by
  let e : Narrative.Ecology := ⟨fun i => if i = 0 then .centaur else .horse,
    fun s => match s with | .horse => 0 | _ => 1, fun _ => 1⟩
  let p : Pasture := ⟨e, fun s => s = .horse, rfl, by
    intro s eq
    cases eq
    exact ⟨rfl,by decide⟩⟩
  exact ⟨p,horseRule p rfl,by simp [p],by decide⟩

-- #avatar #maybe #count 以“化身不计入人数”为一种解释。不假定每次都失效。
def mortalCount (humans agents : Nat) (discount : Bool) :=
  humans + if discount then 0 else agents

theorem mixedPair {hears} (h : Discoveries.Whisper hears) :
    hears false (mortalCount 1 1 false) ∧ ¬ hears false (mortalCount 1 1 true) :=
  ⟨(h _).mpr rfl, fun e => (by decide : 1 ≠ 2) ((h _).mp e)⟩

-- #pSpy #plan #pWhisper #pCancel 耳语的效果独立于刷新和公告判定。
-- 两种遮蔽均启用时还原 Readings.Leak 的强读法。
def overheard (s : Readings.Scene) (muffle silence branch : Bool) :=
  (s.spawned false 2 ∧ s.clear ∧ muffle = false) ∨
    (silence = false ∧ s.outcome .planSpoken branch)

theorem whisperBoundary (s : Readings.Scene) :
    (∀ i, ¬ overheard s true true i) ∧ Fate.Chance (overheard s true false) ∧
    (s.clear → ∀ i, overheard s false true i) := by
  refine ⟨(Readings.stillSpawned s).2, ?_, ?_⟩
  · simpa [Fate.Chance, overheard] using s.chance .planSpoken
  · exact fun clear _ => .inl ⟨(Readings.stillSpawned s).1,clear,rfl⟩

-- #edict #announce #crowd #silent 大庭广众之下听不见，仍可经诏令公告得知。
def Edict (s : Fate.News) (stamped : Prop) := stamped → s.broadcast
theorem publicDecree {s stamped} (h : Fate.Channels s) (rule : Edict s stamped)
    (stamp : stamped) (crowd : s.crowded) : ¬ s.heard ∧ s.known :=
  ⟨h.1 crowd,Cycles.decree h stamped rule stamp⟩

end Zhebang.Ensemble
