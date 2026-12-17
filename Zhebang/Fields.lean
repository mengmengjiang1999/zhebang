namespace Zhebang.Fields

-- #zhangZone #dare #radiusCenter #radiusValue #yuanInside #xuInside
-- 距离单位为里。只解释为“不敢惹”，不保证战斗必胜。许昌的距离单独看待。
def ancientCity (d : Nat) (dared : Prop) := d ≤ 300 → ¬ dared

theorem yuanRoute {a b d : Nat} {dared : Prop} (law : ancientCity d dared)
    (first : a < 80) (second : b < 200) (route : d ≤ a + b) : ¬ dared :=
  law (by omega)

-- #campSpell #nextCamp #campCount 无限连营指任意有限批次之后还能增加。
def camps (total : Nat → Nat) := ∀ n, total n < total (n + 1)

theorem noLastCamp {total} (h : camps total) (n : Nat) :
    ∃ m, n < m ∧ total n < total m := ⟨n+1, Nat.lt_succ_self n, h n⟩

-- #valleySeal #sealHolds #noEscape 只断言维持期间不能出谷。
def valley (active escaped : Nat → Prop) := ∀ t, active t → ¬ escaped t

theorem exitRequiresEnd {active escaped} (h : valley active escaped) {t}
    (out : escaped t) : ¬ active t := fun on => h t on out

-- #dialogueField #outsideSlow #zhaoField #stall 不把识别稿的百分比当作可靠数值。
def dialogue (talking : Prop) (normal outside : Nat) := talking → outside < normal

theorem slower {talking normal outside} (h : dialogue talking normal outside)
    (talk : talking) : outside ≠ normal := Nat.ne_of_lt (h talk)

-- #nanField #longer 只比较折棒描述的退路，不将反问提升为普遍规律。
def retreat (before after : Nat) := before < after

theorem notShorter {a b} (h : retreat a b) : ¬ b ≤ a := Nat.not_le_of_lt h

-- #campField #campDawn #trapField 只表示冲入前后昼夜标签不同，不断言时间倍率。
inductive Light where
  | night | day

def campShift (before after : Light) := before = .night ∧ after = .day

theorem changed {a b} (h : campShift a b) : a ≠ b := by
  rw [h.1, h.2]
  intro bad
  cases bad

-- #graveSite #sameSite #newTomb #refresh 同一处取景可出现不同的墓。
def cemetery (site tomb : Nat → Nat) :=
  ∃ i j, site i = site j ∧ tomb i ≠ tomb j

theorem notUnique {site tomb} (h : cemetery site tomb) :
    ¬ ∃ f : Nat → Nat, ∀ t, f (site t) = tomb t := by
  obtain ⟨i, j, same, diff⟩ := h
  rintro ⟨f, hf⟩
  exact diff ((hf i).symm.trans ((congrArg f same).trans (hf j)))

end Zhebang.Fields
