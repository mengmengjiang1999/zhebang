import Zhebang.Discoveries
namespace Zhebang.Network

-- #portal 折棒以国道传送解释半日行程，不把台词当作速度公理。

-- #west 181 0904 #master 182 0958 #anywhere 182 1002 #delegate 182 0210
-- #jingHub 231 0929 #connected 231 0933 #right 262 1623 #jieting 262 1627
-- 将枢纽与使用权限分开，西凉的权限是强读法。授权只开放已有路径。
inductive Hub | highway | jing | jieting
inductive User | west | sun | zhuge
inductive EndPoint | wu | xuchang | changan | luoyang
structure Network where
  grant : User → Hub → Prop
  route : Hub → EndPoint → Prop

def Reach (m : Network) (u : User) (d : EndPoint) :=
  ∃ h, m.grant u h ∧ m.route h d

structure Charter (m : Network) : Prop where
  west : m.grant .west .highway
  trunk : ∀ d, m.route .highway d
  jing : ∃ a b, a ≠ b ∧ m.route .jing a ∧ m.route .jing b
  jie : m.route .jieting .changan ∧ m.route .jieting .luoyang

theorem delegated {m} (c : Charter m) (h : m.grant .sun .highway) (d : EndPoint) :
    Reach m .west d ∧ Reach m .sun d :=
  ⟨⟨_,c.west,c.trunk d⟩,⟨_,h,c.trunk d⟩⟩

theorem twoCities {m} (c : Charter m) (h : m.grant .zhuge .jieting) :
    Reach m .zhuge .changan ∧ Reach m .zhuge .luoyang :=
  ⟨⟨_,h,c.jie.1⟩,⟨_,h,c.jie.2⟩⟩

theorem lossNeedsNoBypass {m} (only : ∀ h, m.grant .zhuge h → h = .jieting)
    (lost : ¬ m.grant .zhuge .jieting) (d) : ¬ Reach m .zhuge d := by
  rintro ⟨h,g,_⟩
  exact lost ((only h g) ▸ g)

-- 反例：同时有国道权限时，失去街亭不必失去可达性。
def bypass : Network where
  grant _ h := h = .highway
  route _ _ := True

theorem redundancy : Charter bypass ∧ ¬ bypass.grant .zhuge .jieting ∧
    Reach bypass .zhuge .luoyang := by
  refine ⟨⟨rfl,fun _ => trivial,⟨.wu,.xuchang,?_,trivial,trivial⟩,
    trivial,trivial⟩,?_,⟨.highway,rfl,trivial⟩⟩ <;> intro e <;> contradiction

-- #bug 191 0717 #many 191 0719 #point 191 0714
-- #firstSpy 167 0027 #secondSpy 167 0032 刷新与人数是不同问题。
def Multiplicity (count : Nat → Nat) (hears : Bool → Nat → Prop) :=
  (∀ n, hears false n ↔ 0 < count n) ∧ 1 < count 2

theorem groupSpawn : ∃ count hears, Discoveries.Whisper hears ∧ Multiplicity count hears := by
  refine ⟨fun n => if n = 2 then 2 else 0,fun _ n => n = 2,
    fun _ => Iff.rfl,?_,by decide⟩
  intro n
  by_cases h : n = 2 <;> simp [h]

-- #starlight 153 2120 #daylight 153 2122 #nightBonus 186 1659 #dawnChoice 249 1425
-- 用同一基础值比较。白天减益是可选参数，自然数截断到零。
theorem fasterAtNight (base bonus penalty : Nat) (pos : 0 < bonus) :
    base - penalty < base + bonus := by omega

-- #distort re08 1052 #frequent #drift 个体空间扭曲与大范围漂移是两个假说。
def SideEffects (warp drift : Bool → Prop) := warp true ∧ drift true
theorem localOnly : ∃ w d, SideEffects w d ∧ w false ∧ ¬ d false :=
  ⟨fun _ => True,fun busy => busy = true,⟨trivial,rfl⟩,trivial,by decide⟩

-- 将两条早期国道观察投影回原来的三地点地图，仅保留国道的两个出口。
def project (m : Network) : World.Model where
  xiaopei := World.phase
  portal a b := a = .highway ∧
    ((b = .wu ∧ m.route .highway .wu) ∨ (b = .xuchang ∧ m.route .highway .xuchang))

theorem preserves {m} (c : Charter m) :
    World.Laws (project m) ∧ Discoveries.Geography (project m) Discoveries.sample := by
  have h : World.Laws (project m) :=
    ⟨fun _ => rfl,⟨rfl,.inl ⟨rfl,c.trunk _⟩⟩,⟨rfl,.inr ⟨rfl,c.trunk _⟩⟩⟩
  refine ⟨h,fun _ e => e,fun _ _ => rfl,⟨.highway,.wu,h.toWu,?_⟩⟩
  intro e
  have bad : World.Place.wu = .highway := e.1
  contradiction

end Zhebang.Network
