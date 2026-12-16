import Std

namespace Zhebang.Xiaopei

-- 两次方位判断之间插入一个未观测的采样点。徐州为原点，北为正。
inductive Sample where
  | first | middle | last
open Sample

structure Point where
  x : Int
  y : Int

abbrev Path := Sample → Point

-- #southGate、#northGate 是原片对白。以下是两条可撤销的解释规则。
structure Reading where
  enteredSouth : Prop
  guardsNorth : Prop

def Fits (r : Reading) (p : Path) : Prop :=
  (r.enteredSouth → (p first).y < 0) ∧ (r.guardsNorth → 0 < (p last).y)

def Fixed (p : Path) : Prop := ∀ t, p t = p first

theorem fixed_iff (r : Reading) :
    (∃ p, Fits r p ∧ Fixed p) ↔ ¬ (r.enteredSouth ∧ r.guardsNorth) := by
  constructor
  · rintro ⟨p, ⟨hs, hn⟩, hf⟩ ⟨s,n⟩
    have h := hn n
    rw [hf last] at h
    have neg := hs s
    omega
  · intro h
    by_cases s : r.enteredSouth
    · exact ⟨fun _ => ⟨0,-1⟩, ⟨fun _ => by decide,
          fun n => (h ⟨s,n⟩).elim⟩, fun _ => rfl⟩
    · exact ⟨fun _ => ⟨0,1⟩, ⟨fun a => (s a).elim,
          fun _ => by decide⟩, fun _ => rfl⟩

def radiusSq (q : Point) := q.x*q.x + q.y*q.y

-- #satellite 圆周运动的必要条件。等半径本身不足以证明绕行。
def SameRadius (p : Path) : Prop :=
  ∀ t, radiusSq (p t) = radiusSq (p first)

def route (middleX : Int) : Path
  | first => ⟨0,-1⟩
  | middle => ⟨middleX,0⟩
  | last => ⟨0,1⟩

theorem ambiguous :
    ∃ p q : Path, Fits ⟨True,True⟩ p ∧ Fits ⟨True,True⟩ q ∧
      p first = q first ∧ p last = q last ∧ SameRadius p ∧ ¬ SameRadius q := by
  refine ⟨route 1, route 2, ?_, ?_, rfl, rfl, ?_, ?_⟩
  · exact ⟨fun _ => by decide, fun _ => by decide⟩
  · exact ⟨fun _ => by decide, fun _ => by decide⟩
  · intro t
    cases t <;> rfl
  · intro h
    have bad : (4 : Int) = 1 := h middle
    contradiction
end Zhebang.Xiaopei
