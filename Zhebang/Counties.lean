namespace Zhebang.Counties

-- #eachCity #likelySeat #takeCity #otherForces #switchSides #oneCity
-- #yanCity #yanExplicit 同名城大概率为州治是猜测，州治身份不作为投降的条件。
structure Conquest (hasNamesake captured switched : String → Prop) : Prop where
  namesake : ∀ province, hasNamesake province
  surrender : ∀ province, captured province → switched province

theorem oneCitySuffices {has captured switched} (law : Conquest has captured switched)
    (province : String) : has province ∧ (captured province → switched province) :=
  ⟨law.namesake province, law.surrender province⟩

-- #wholeProvince #mansionReading #cityReading #jiAliases #jiScope
-- 这里按语境记录三种用法。府宅是折棒听到“一座”时的初判。
inductive Sense where
  | province | mansion | city

inductive Context where
  | regional | building | construction

def jiOffice : Context → Sense
  | .regional => .province
  | .building => .mansion
  | .construction => .city

theorem multipleSenses : jiOffice .regional ≠ jiOffice .construction := by
  intro same
  cases same

-- #westCount #westFirst 只对照折棒指明的两个版本。原著五十四州另计。
inductive Edition where
  | broadcast | reviewed

def westCount : Edition → Nat
  | .broadcast => 54
  | .reviewed => 12

theorem differentCounts : westCount .broadcast ≠ westCount .reviewed := by decide

-- #threeCommanderies #taoClaim #firstDangyang #hanSeized #jiGuess
-- 以 098 期回放口述为据。韩馥占地与管辖变化之间的因果仍是猜想。
inductive Jurisdiction where
  | xu | ji

def dangyang (earlier later : Jurisdiction) := earlier = .xu ∧ later = .ji

theorem changedClaim {a b} (h : dangyang a b) : a ≠ b := by
  rw [h.1,h.2]
  intro e
  cases e

-- #rewardJi #receiptJi #threePaid 原片是许诺。实际转交只在折棒的回顾中采纳。
structure Enclave (promised received : Nat) (separate : Prop) : Prop where
  reward : promised = 3
  delivered : received = promised
  detached : separate

theorem threeCities {a b p} (h : Enclave a b p) : b = 3 ∧ p :=
  ⟨h.delivered.trans h.reward, h.detached⟩

-- #jiLord #jingLord #nanyangLord #detachedXu 限 033 期所列三人，假设接管徐州。
inductive Lord where
  | yuanShao | liuBiao | yuanShu

def detached (wouldBeEnclave : Lord → Prop) := ∀ lord, wouldBeEnclave lord

theorem bothYuan {p} (h : detached p) : p .yuanShao ∧ p .yuanShu :=
  ⟨h _,h _⟩

-- #minPlace #minOnly #minCounty #minNotReal 折棒只说“应该”，不作历史断言。
inductive Rank where
  | county | commandery

def minRank (inDrama reference : Rank) := inDrama = .commandery ∧ reference = .county

theorem minInEpisode {a b} (h : minRank a b) : a ≠ b := by
  rw [h.1, h.2]
  intro e
  cases e

-- #fourLook #lingling #guiyang #changshaCopies #sameFour
-- 仅编码外观，未将不同的郡认作同一行政单位。
def clones {Image : Type} (appearance : Fin 4 → Image) :=
  ∀ i, appearance i = appearance 0

theorem sameView {Image : Type} {a : Fin 4 → Image} (h : clones a) (i j : Fin 4) :
    a i = a j := (h i).trans (h j).symm

-- #yeMissing #staysXu 224 的叙事中心说，只描述魏王驻地，无关曹操外出征战。
inductive Court where
  | xu | ye

def seat (court : Nat → Court) := ∀ t, court t = .xu

theorem notYe {court} (h : seat court) (t : Nat) : court t ≠ .ye := by
  rw [h t]
  intro e
  cases e

-- #raidXu #emptyXu #emptyHand #cannotTarget 未成行的奔袭是动机，空城技能是猜想。
def emptyCapital (unmanned targetable : Prop) := unmanned → ¬ targetable

theorem untargetable {u t} (law : emptyCapital u t) (empty : u) : ¬ t := law empty

end Zhebang.Counties
