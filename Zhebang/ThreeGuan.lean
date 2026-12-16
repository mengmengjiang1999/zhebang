import Zhebang.Traits
namespace Zhebang.ThreeGuan

-- #knownPair 080 0601 #twoForms 221 0857 #otherForm re07 1140
-- #notCivil re07 1143 #notMartial re07 1145
-- 文、武是两具常驻化身的称呼，不把每次演文戏的人都定义成孙乾。
inductive Form | «本体» | «文关羽» | «武关羽» | «临时» (id : Nat) deriving DecidableEq

def identity : Form → Option String
  | .«本体» => some "关羽"
  | .«文关羽» => some "孙乾"
  | .«武关羽» => some "周仓"
  | .«临时» _ => none

def regular : Form → Bool
  | .«文关羽» | .«武关羽» => true
  | _ => false

theorem twoRegular (x : Form) :
    regular x = true ↔ x = .«文关羽» ∨ x = .«武关羽» := by
  cases x <;> simp [regular]

-- #oneCivil 206 1649 文戏镜头至多一个关羽形象，允许孙乾、周仓以本人身份同场。
def Civil (plays : Form → Prop) := ∀ x y, plays x → plays y → x = y

theorem exclusive {plays} (h : Civil plays) (s : plays .«文关羽») : ¬ plays .«武关羽» := by
  intro z
  have e := h _ _ s z
  contradiction

-- #beforeExit 221 0904 #recallBoth 221 0905 #mergeGuan 221 0908
-- 时间是剧情事件次序。只约束两具常驻化身，归位是下线的必要条件。
structure Story where
  recalled : Form → Nat → Prop
  exitAt : Nat → Prop

def Joined (s : Story) (t : Nat) :=
  ∀ f, regular f = true → ∃ i, i < t ∧ s.recalled f i

def Law (s : Story) := ∀ t, s.exitAt t → Joined s t

theorem needBoth {s : Story} {t} (h : Law s) (e : s.exitAt t) :
    (∃ i, i < t ∧ s.recalled .«文关羽» i) ∧ (∃ i, i < t ∧ s.recalled .«武关羽» i) :=
  ⟨h t e _ rfl,h t e _ rfl⟩

theorem temporaryOptional : ∃ s : Story, Law s ∧ s.exitAt 2 ∧
    ∀ i n, ¬ s.recalled (.«临时» n) i := by
  refine ⟨⟨fun f i => regular f = true ∧ i = 1,fun t => t = 2⟩,?_,rfl,?_⟩
  · intro t ht f hf
    change t = 2 at ht
    exact ⟨1,by omega,hf,rfl⟩
  · simp [regular]

-- #burden #rare 延续旧模型每次出场一单位折损，按实际代演者统计。
def cost (f : Form) (xs : List Form) := xs.count f

theorem accounted (xs : List Form) (h : ∀ f ∈ xs, f = .«本体» ∨ regular f = true) :
    cost .«本体» xs + cost .«文关羽» xs + cost .«武关羽» xs = xs.length := by
  unfold cost
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have rest := ih (fun f m => h f (List.mem_cons_of_mem _ m))
    have hx := h x (by simp)
    rw [twoRegular] at hx
    rcases hx with rfl | rfl | rfl <;> simp <;> omega

-- 旧双开模型只取本体和周仓两个分支。
def legacy (online : Bool) : Form := if online then .«本体» else .«武关羽»

theorem compatible (online : Bool) :
    (legacy online = .«武关羽» ↔ Characters.pilot online .guan = .zhou) := by
  cases online <;> decide

end Zhebang.ThreeGuan
