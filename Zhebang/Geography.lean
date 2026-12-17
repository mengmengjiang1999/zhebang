namespace Zhebang.Geography

-- #xuParts #xuSum 徐州城单列，六郡分别列项。这里只计台词中的组成项。
inductive XuPart where
  | city
  | commandery (index : Fin 6)

def xuIndex : XuPart → Nat
  | .city => 0
  | .commandery i => i.val + 1

theorem separate (i : Fin 6) : xuIndex .city ≠ xuIndex (.commandery i) := by
  simp [xuIndex]

-- #mixKinds #sameName #asCity #asPass #noDistinction 允许同名多种用法，不等同区划本身。
inductive Kind where
  | province | commandery | county | city | pass

def mixed (usage : String → Kind → Prop) (place : String) :=
  ∃ a b, a ≠ b ∧ usage place a ∧ usage place b

theorem xuzhouMixed {usage : String → Kind → Prop}
    (city : usage "徐州" .city) (gate : usage "徐州" .pass) :
    mixed usage "徐州" := ⟨.city, .pass, (by intro h; cases h), city, gate⟩

-- #movingPlates #notFixed #allWays #jiDrift 090、098 的猜想没有要求先开门。
-- 只要求每个时点之后还有位置变化，不设速度、路径或每步必动。
def mobile (position : Nat → Int × Int) :=
  ∀ t, ∃ later, t < later ∧ position later ≠ position t

theorem notStationary {p : Nat → Int × Int} (h : mobile p) (t : Nat) :
    ¬ ∀ u, t < u → p u = p t := by
  obtain ⟨u, hu, moved⟩ := h t
  exact fun fixed => moved (fixed u hu)

-- #hanBorderGuess #hanSize #hanMaybe #hanWei #hanBorder #hanTwelve #hanRegions
-- 接壤是另外一条说法，不从郡数推出。雍凉关中是范围描述，不作十二郡名单。
inductive Region where
  | yong | liang | guanzhong

structure Hanzhong (count : Nat) (covers : Region → Prop) (bordersPlains : Prop) : Prop where
  twelve : count = 12
  extent : ∀ r, covers r
  border : bordersPlains

theorem hanReading {n covers border} (h : Hanzhong n covers border) :
    n = 12 ∧ covers .yong ∧ covers .liang ∧ covers .guanzhong ∧ border :=
  ⟨h.twelve, h.extent _, h.extent _, h.extent _, h.border⟩

-- #xiangPlains #xuPlains #wholePlate #wuPlains #widePlains #eastPlains #allPlains
-- re07 的夸张强读法。称作“中原”不排除同时属于江东等区域。
def allPlains (inPlains : String → Prop) := ∀ place, inPlains place

theorem examples {inside : String → Prop} (h : allPlains inside) :
    inside "徐州" ∧ inside "襄阳" ∧ inside "江东" := ⟨h _, h _, h _⟩

-- #neutralQuestion #stillAttacking #neutralGuess 攻城命令不等于占领记录。
inductive Holder where
  | wei | shu | neutral

def wuduCompatible (owner : Holder) (shuAttacks weiOrdered : Prop) :=
  shuAttacks ∧ weiOrdered ∧ owner ≠ .shu

theorem neutralPossible {a b : Prop} (attacks : a) (order : b) :
    wuduCompatible .neutral a b ∧ wuduCompatible .wei a b :=
  ⟨⟨attacks, order, by intro h; cases h⟩, ⟨attacks, order, by intro h; cases h⟩⟩

end Zhebang.Geography
