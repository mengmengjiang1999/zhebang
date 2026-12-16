import Zhebang.Cycles
import Zhebang.Conversion
namespace Zhebang.Assembly

-- #absentCao 005 0032 #standardYuan #limitYuan #excluded re02 1813
-- #guests re08 0915 #included re08 0919 #counted re08 0922 #void re08 0923
-- 一个出席者默认代表一路。额外席位记录同一路的重复身影，刘备、曹操为两名来宾。
structure Attendance where
  visible : Nat
  missing : Nat
  duplicates : Nat
  guests : Nat

def Meeting (run : Cycles.Run) (a : Attendance) :=
  Cycles.Canon run ∧ a.visible + a.missing = run.count ∧
  a.visible + a.duplicates + a.guests = 18 ∧ a.guests = 2

theorem deficit {r a} (h : Meeting r a) : a.missing = 2 + a.duplicates := by
  unfold Meeting Cycles.Canon at h
  omega

theorem exactlyTwo {r a} (h : Meeting r a) : a.missing = 2 ↔ a.duplicates = 0 := by
  rw [deficit h]
  omega

theorem examples : Meeting (Cycles.demo .yuan) ⟨16,2,0,2⟩ ∧
    Meeting (Cycles.demo .yuan) ⟨15,3,1,2⟩ :=
  ⟨⟨rfl,rfl,rfl,rfl⟩,⟨rfl,rfl,rfl,rfl⟩⟩

-- #han 012 1043 #bothHan 012 1046 若确实只有一位韩姓诸侯，两处韩姓标记不能证明有两路。
def UniqueHan (surnameHan : Nat → Prop) := ∃ h, ∀ i, surnameHan i ↔ i = h
theorem oneHan {han i j} (h : UniqueHan han) (a : han i) (b : han j) : i = j := by
  obtain ⟨_,only⟩ := h
  exact ((only i).mp a).trans ((only j).mp b).symm

-- #rebels 007 1108 #alliance 011 0411 #allRebels 047 0941 #lock
-- 将会盟上的“反贼”标签限制在成员和剧情时段内。全员全时段的强读法会与荀彧定格冲突。
def League (member : Nat → Prop) (role : Nat → XunYu.Role) :=
  ∀ i, member i → role i = .rebel

theorem notMember {member role i} (l : League member role)
    (loyal : role i = .loyal) : ¬ member i := by
  intro m
  have bad := (l i m).symm.trans loyal
  contradiction

theorem globalImpossible (p : Conversion.Persona) (n : Nat) :
    (Conversion.play (Conversion.erode p) n).role ≠ .rebel := by
  rw [Conversion.locked]
  decide

end Zhebang.Assembly
