import Std
namespace Zhebang.Claims

-- #guo 048 0832 #currency 232 1447 #value 232 1449 #inflation 232 1501
-- 郭嘉台词经折棒外推。只比较相对价值，不指定价格公式。
def Depreciates (value : Nat → Int) :=
  ∀ a b, 0 < a → a < b → value b < value a

theorem dilution {v} (h : Depreciates v) :
    v 4 < v 3 ∧ v 3 < v 2 ∧ v 2 < v 1 :=
  ⟨h 3 4 (by decide) (by decide),h 2 3 (by decide) (by decide),h 1 2 (by decide) (by decide)⟩

theorem exampleValue : Depreciates (fun n => -(n : Int)) := by
  intro a b _ h
  change -(b : Int) < -(a : Int)
  omega

-- #observer 031 0739 #challenge 031 0747 #winner 239 1751 #question 239 1800
-- 折棒质疑“坐观成败者必胜”。检验强读法与唯一赢家约束。
def Spectator (waits wins : Nat → Prop) := ∀ i, waits i → wins i
theorem twoObservers {waits wins a b} (h : Spectator waits wins)
    (x : waits a) (y : waits b) (d : a ≠ b) :
    ¬ ∃ w, ∀ i, wins i → i = w := by
  rintro ⟨w,u⟩
  exact d ((u a (h a x)).trans (u b (h b y)).symm)

-- #last 076 0011 #adopt 076 0013 #discard 076 0015 #lastTalk 076 0018
def yuan (initial : Nat) (proposals : List Nat) := proposals.foldl (fun _ new => new) initial
theorem lastWord (x y : Nat) (xs : List Nat) : yuan x (xs ++ [y]) = y := by
  simp [yuan,List.foldl_append]

-- #auto 075 0222 #follow 076 0003 #switchClass 034 0713 #change 034 0715
-- 跟随只要求位置同步，不要求同时切换职业。
structure Character where
  place : Nat → Nat
  job : Nat → Bool
def Follow (a b : Character) := ∀ t, a.place t = b.place t
theorem differentJobs : ∃ a b, Follow a b ∧ a.job 0 ≠ a.job 1 ∧ b.job 0 = b.job 1 :=
  ⟨⟨id,fun t => decide (t = 0)⟩,⟨id,fun _ => false⟩,fun _ => rfl,by decide,rfl⟩

-- #fifteen 268 0715 #fourteen 268 0718 #lastDay 268 0720
-- 陈仓十五日是折棒给的假设例。仅计算抽象倒计时。
def remaining (budget elapsed : Nat) := budget - elapsed
theorem penultimate (n : Nat) : remaining (n+1) n = 1 ∧ remaining (n+1) (n+1) = 0 := by
  unfold remaining; omega
theorem chencang : remaining 15 14 = 1 ∧ remaining 15 15 = 0 := penultimate 14

-- #flag 270 0851 #repeatable 270 0853 #disabled 270 0906
-- 帅旗是反问中的假设。只抽象画面位移和领域开关。
def displacement (blocked : Bool) (count : Nat) := if blocked then 0 else count * 30
theorem flagStops (n : Nat) : displacement true (n+1) < displacement false (n+1) := by
  simp [displacement]

-- #bothCities 260 1219 #mountain 275 0603 #againMountain 287 0829
-- 反问中的双城同步扣血，及野生中立角色不下山。均只在选中该假设时使用。
def Twin (a b hit : Prop) := hit → a ∧ b
theorem singleCity {a b hit} (h : Twin a b hit) (off : ¬ b) : ¬ hit :=
  fun e => off (h e).2

def Wild (localOnly : Bool → Prop) := ¬ localOnly false
theorem highOnly {localOnly} (h : Wild localOnly) {hill : Bool}
    (e : localOnly hill) : hill = true := by
  cases hill
  · exact (h e).elim
  · rfl

end Zhebang.Claims
