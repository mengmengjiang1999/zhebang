namespace Zhebang.Locations

-- #yuanDistance #yuanTrait #yuanChanging #yuanActive #bohaiVisit #pingVisit #youVisit #westVisit
-- re07 列举的是解说设想的沿途地点，不给出速度或真实日期。
inductive Stop where
  | bohai | pingyang | youzhou | xiliang

def invitations (position : Nat → Stop) :=
  position 0 = .bohai ∧ position 1 = .pingyang ∧
  position 2 = .youzhou ∧ position 3 = .xiliang

theorem moves {position} (h : invitations position) : position 0 ≠ position 3 := by
  rw [h.1, h.2.2.2]
  intro impossible
  cases impossible

-- #changshaClock #fastZone #twoDays 比较同一故事段的两种计日，不固定全剧倍率。
def changsha (reported depicted : Nat) := reported = 19 ∧ depicted = 2

theorem faster {a b} (h : changsha a b) : b < a := by
  rw [h.1,h.2]
  decide

-- #luoRoad #roadAmbush #betweenCities #wildSpawn #gateTerrain
-- “随机”只抽象成有刷新和没刷新的可能，不规定概率。
def ambush (possible : Bool → Prop) := possible true ∧ possible false

theorem notGuaranteed {possible} (h : ambush possible) :
    ¬ ∀ result, possible result → result = true := by
  intro certain
  have bad := certain false h.2
  cases bad

end Zhebang.Locations
