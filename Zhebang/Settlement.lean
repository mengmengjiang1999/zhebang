import Zhebang.Regions
namespace Zhebang.Settlement
open Discoveries

-- #dayThree 134 0312 #third 134 0320 #fourth #guarantee 111 0013
-- 以第一次成功的序号（从一开始）表述两种最迟期限。
def Deadline (limit first : Nat) := 0 < first ∧ first ≤ limit
theorem limits : (∀ n, Deadline 3 n → Deadline 4 n) ∧
    (∃ n, Deadline 4 n ∧ ¬ Deadline 3 n) := by
  unfold Deadline
  constructor
  · omega
  · exact ⟨4,by decide⟩

-- #postpone 247 1144 #stack 247 1146 #opponent 247 1149 #release 247 1151
-- #layers 261 1932 #zoneBlock 270 0426 #cannot 270 0429 #again 274 0937
-- 一次延迟算一层。禁魔时不增加，尚未结算的旧层是否消失不作剧情断言。
structure Stack where
  sad : Nat
  proud : Nat

def add (blocked : Bool) (s : Stack) (n : Nat) : Stack :=
  if blocked then s else ⟨s.sad+n,s.proud+n⟩

def settle (s : Stack) (win : Bool) := 0 < s.sad → win = true

theorem threeStacks (s : Stack) : add false (add false (add false s 1) 1) 1 =
    add false s 3 := rfl

theorem paired (s : Stack) (n : Nat) :
    (add false s n).sad + s.proud = (add false s n).proud + s.sad := by
  simp [add]; omega

theorem savedWin (s : Stack) {w} (h : settle (add false s 3) w) : w = true :=
  h (by simp [add])

theorem noGuarantee : settle (add true ⟨0,0⟩ 3) false := by
  simp [settle,add]

-- #threshold 283 1935 #judged 283 1937 #grieving 283 1940 #arrogant 283 1942
-- 只对这一幕使用画面事件判定，不推广到所有剧情。
def Judge (flag : Prop) (a b : Round) :=
  (a.win = false ↔ flag) ∧ (b.win = true ↔ flag)

theorem linked {flag a b c d} (h : Judge flag a b) (f : flag)
    (left : Elo a c) (right : Elo b d) : a.sad ∧ b.proud ∧ c.win ≠ d.win := by
  have ha := left.defeat (h.1.mpr f)
  have hb := right.victory (h.2.mpr f)
  exact ⟨ha,hb,by rw [left.rebound ha,right.reversal hb]; decide⟩

-- #unknownLife 014 0150 #unclear 093 0843 #dead 093 0848 #alive 236 1915
-- #returnsAlive 260 1252 #repeat 264 1136 “判死”是信息缺省值，允许后续更新。
def presumedAlive (report : Option Bool) := report.getD false
theorem reversible : presumedAlive none = presumedAlive (some false) ∧
    presumedAlive none ≠ presumedAlive (some true) := ⟨rfl,by decide⟩

-- #target 126 1205 #refuge #blame #huoshou
-- 三种归属规则若都给出唯一目标，就必须一致。这里不自行指定优先级。
def UniqueBlame (guilty : Nat → Prop) := ∀ a b, guilty a → guilty b → a = b
theorem conflict {guilty a b} (actor : guilty a) (host : guilty b) (diff : a ≠ b) :
    ¬ UniqueBlame guilty := fun h => diff (h a b actor host)

end Zhebang.Settlement
