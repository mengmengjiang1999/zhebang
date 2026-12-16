import Zhebang.Narrative
namespace Zhebang.Scenes

-- #chainPalace 038 1552 #anyEvent 048 0030 #court 048 0033 #mourning 048 0039
-- #capital 208 0415 #hotel re01 1857 名称指向多处，且不同事件能在同一布景发生。
structure Palace where
  branch : Nat → Prop
  mayHost : Nat → Nat → Prop
  chain : ∃ i j, branch i ∧ branch j ∧ i ≠ j
  universal : ∀ i, branch i → ∀ event, mayHost i event

theorem ambiguous (p : Palace) (event : Nat) :
    ∃ i j, p.mayHost i event ∧ p.mayHost j event ∧ i ≠ j := by
  obtain ⟨i,j,a,b,d⟩ := p.chain
  exact ⟨i,j,p.universal i a event,p.universal j b event,d⟩

-- #carriage 198 0011 #boat 159 0004 #pocket 200 1022 #untargetable 200 1024
-- 异次元空间中的角色可以存在但未在画面中出现。百人马车不推出普通容量。
def Manifest (ordinary hidden : Nat) := ordinary + hidden = 100
theorem hiddenLoad {n h} (m : Manifest n h) (small : n < 100) : 0 < h := by
  unfold Manifest at m
  omega

-- #drunk 185 0952 #flipCard 210 0540 #secondPhase 225 1905 #wineInsult 225 1914
-- #burst 225 1915 #guard 226 0952 #poem 226 0956
structure CaoZhi where
  drunk : Prop
  insultWine : Prop
  outburst : Prop
  selected : Prop
  sevenSteps : Prop

structure Rules (c : CaoZhi) : Prop where
  protectedState : c.drunk → ¬ c.selected
  phaseTwo : c.drunk → c.insultWine → c.outburst
  plot : c.sevenSteps → c.selected

theorem soberScene {c} (h : Rules c) (p : c.sevenSteps) : ¬ c.drunk :=
  fun d => h.protectedState d (h.plot p)

theorem secondPhase {c} (h : Rules c) (d : c.drunk) (i : c.insultWine) :
    c.outburst ∧ ¬ c.sevenSteps := ⟨h.phaseTwo d i,fun p => soberScene h p d⟩

-- #smell 131 0611 #truthBySmell 131 0614 #letter 215 0352 #request 215 0354
-- 曹操读真假，孙权读语气。同为恳求也可以一真一假。
structure Letter where
  fact : Bool
  plea : Bool
def Reads (cao sun : Letter → Bool) :=
  (∀ l, cao l = l.fact) ∧ (∀ l, sun l = true)

theorem sameTone {cao sun} (h : Reads cao sun) :
    ∃ a b, cao a ≠ cao b ∧ sun a = sun b := by
  refine ⟨⟨true,true⟩,⟨false,false⟩,?_,?_⟩
  · rw [h.1,h.1]; decide
  · rw [h.2,h.2]

-- #riverTime 048 0012 #whiteHair 048 0014 #missingArc 255 1919
-- #deleted 255 1924 #splice 255 1930 #zeroFrame 058 0119 #song 166 0653
-- 从原时间线上删去连续片段，拼接后相邻镜头的原始时间不必相邻。
def sourceTime (cut gap i : Nat) := if i < cut then i else i + gap
theorem jump (cut gap : Nat) :
    sourceTime (cut+1) gap (cut+1) = sourceTime (cut+1) gap cut + gap + 1 := by
  unfold sourceTime
  split <;> split <;> omega

theorem omitted (cut gap i : Nat) (pos : 0 < gap) : sourceTime cut gap i ≠ cut := by
  unfold sourceTime
  split <;> omega

-- 异次元与醉酒可以分别解释“无法选中”，不反推是哪一种。
def selectable (pocket drunk : Bool) := !(pocket || drunk)
theorem indistinguishable : selectable true false = selectable false true ∧
    selectable true false = false := ⟨rfl,rfl⟩

-- 零帧起手约束播放帧，时间删除改变原剧情时间。两者可以共存。
theorem songAtCut (c gap : Nat) : ∃ scene : Narrative.Cut, Narrative.Seamless scene ∧
    scene.frame (c+1) = c+1 ∧ scene.day (c+1) = scene.day c + gap + 1 :=
  ⟨⟨id,sourceTime (c+1) gap⟩,fun _ => rfl,rfl,jump c gap⟩

end Zhebang.Scenes
