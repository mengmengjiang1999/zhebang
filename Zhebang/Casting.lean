import Zhebang.Cast

namespace Zhebang.Casting
open People

-- #workAcross 082 0807 #sideJobs 090 0820
-- 阵营指接活地点，不给孙乾本人改阵营。
inductive Camp | cao | sun | liu deriving DecidableEq

def bookings (p : Profile) : List Camp :=
  if Cast.linked p "sideJobs" then [.cao, .sun, .liu] else []

theorem allThree (c : Camp) : c ∈ bookings «孙乾» := by
  cases c <;> decide

theorem noSoleEmployer : ¬ ∃ c, ∀ d ∈ bookings «孙乾», d = c := by
  rintro ⟨c,h⟩
  have bad := (h .cao (allThree _)).trans (h .liu (allThree _)).symm
  cases bad

-- #xue 114 0503 #civilHuang 151 0401 #weiYan 263 0110 #former 263 0117
-- #jian 162 0926 #otherJob 162 0929 同期可以有人代班，代班关系只查直接记录。
def credits : List (String × String) :=
  [("简雍","孙乾"), ("孙乾","东吴伏兵"), ("孙乾","薛综"),
   ("孙乾","文黄忠"), ("孙乾","魏延"), ("孙乾","文关羽")]

theorem concurrent : ("简雍","孙乾") ∈ credits ∧ ("孙乾","东吴伏兵") ∈ credits := by decide

theorem noInheritedPart :
    ¬ ∀ a b c, (a,b) ∈ credits → (b,c) ∈ credits → (a,c) ∈ credits := by
  intro h
  exact (by decide : ("简雍","东吴伏兵") ∉ credits) (h _ _ _ concurrent.1 concurrent.2)

theorem civilGuan :
    (Cast.performer .«文关羽»).map Profile.name = some «孙乾».name ∧
    («孙乾».name,"文关羽") ∈ credits := by decide

-- #qingExtra 094 1220 #extraRegular 146 1005 #hasName 153 0554
-- #liuXian 153 0557 #jiangQin 153 0559
structure Career where
  regular : Option String
  gigs : List String

def promote (s : Career) (role : Profile) : Career := {s with regular := some role.name}

def guest (s : Career) (role : String) : Career := {s with gigs := role :: s.gigs}

-- #stillWorks 169 0716 #mainJob 206 0507 #confirmedJob 206 0508
theorem keepsJob (s : Career) (rs : List String) :
    (rs.foldl guest s).regular = s.regular := by
  induction rs generalizing s with
  | nil => rfl
  | cons r rs ih => exact ih (guest s r)

-- #qinMi 254 1744 #liaoHua 257 1017
def tangStart : Career := ⟨none, ["清朝兵"]⟩
def tangLater := ["秦宓","廖化"].foldl guest (promote tangStart «蒋钦»)

theorem tangCareer :
    tangStart.regular = none ∧ tangLater.regular = some "蒋钦" ∧
    "秦宓" ∈ tangLater.gigs ∧ "廖化" ∈ tangLater.gigs := by decide

theorem distinctPromotions (s : Career) :
    (promote s «刘贤»).regular ≠ tangLater.regular := by
  change some "刘贤" ≠ some "蒋钦"
  decide

end Zhebang.Casting
