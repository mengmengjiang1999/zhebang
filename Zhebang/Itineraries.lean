namespace Zhebang.Itineraries

-- #passNorthwest #weiAbove #passBank #mapPair #pairWest #nearWugong
-- 横纵坐标只表达相对方向。渭水在潼关处的南北参照与长安分开。
structure Point where
  east : Int
  north : Int

def northwest (a b : Point) := a.east < b.east ∧ b.north < a.north

structure Sketch (capital pass zuofengyi gaoling : Point) (river : Int)
    (besideWugong : Prop) : Prop where
  gate : northwest pass capital
  bank : river < pass.north
  left : northwest zuofengyi capital
  gao : northwest gaoling capital
  next : besideWugong

theorem northOfBoth {c p l g w b} (h : Sketch c p l g w b) :
    c.north < p.north ∧ w < p.north := ⟨h.gate.2,h.bank⟩

-- #maNorth #maAgain #waitRiver #caoCross 折棒只在交锋之后把马超放在北岸。
inductive Bank where
  | north | south

def rendezvous (ma caoAfterCrossing : Bank) := ma = .north ∧ caoAfterCrossing = .north

theorem sameBank {m c} (h : rendezvous m c) : m = c := h.1.trans h.2.symm

-- #streetFar #streetVaries #streetRoad #streetRear
-- 两种远近描述没有共同测量起点。只记录远处一幕的下界，近处不填具体里数。
structure Jieting (onRoad : Prop) (near far : Nat) : Prop where
  highway : onRoad
  contrast : near < far
  reported : 300 < far

theorem noFixedDistance {road a b} (h : Jieting road a b) : a ≠ b :=
  Nat.ne_of_lt h.contrast

-- #yuanLi #yuanEarlier #yuanLater 第 070 期询问时的所在处，不等于任意袁军驻地。
def distanceToXu (li : Nat) := li = 250

theorem belowDayMarch {li} (h : distanceToXu li) : li < 300 := by
  rw [show li = 250 from h]
  decide

-- #bowangRoute #guanWait #fireOrder
inductive Site where
  | city | slope | behindCity

def bowang (start goal waiting : Site) :=
  start = .city ∧ goal = .slope ∧ waiting = .behindCity

theorem separatePosts {a b c} (h : bowang a b c) : c ≠ b := by
  rw [h.2.2, h.2.1]
  intro e
  cases e

-- #chengduRoad #mustCross #trunkLinks #envoy 遇见使者仅为可能，不能确认搜信属实。
def supplyRoute (returnsViaRoute crossesRoad : Prop) := returnsViaRoute → crossesRoad

theorem onTrunk {r c} (h : supplyRoute r c) (back : r) : c := h back

-- #graveRoad #honorRoad #smallRoad #roadViews #dayNight #reverseShot #nightShot
-- 国道上的地点和“小新三国道”的镜头复用是两种说法。
inductive Landmark where
  | jieting | guanTomb

def trunk (onRoad : Landmark → Prop) := onRoad .jieting ∧ onRoad .guanTomb

theorem landmarks {onRoad} (h : trunk onRoad) (l : Landmark) : onRoad l := by
  cases l
  · exact h.1
  · exact h.2

def reused (seen : Bool → Prop) := seen true ∧ seen false

theorem bothTimes {seen} (h : reused seen) (day : Bool) : seen day := by
  cases day
  · exact h.2
  · exact h.1

-- #fiveToJing #usualMarch 是曹军的预计行程，未确认实际抵达。
def jingEstimate (depart expected : Nat) := expected = depart + 5

theorem fiveDays {d e} (h : jingEstimate d e) : e - d = 5 := by
  rw [show e = d + 5 from h, Nat.add_sub_cancel_left]

-- #wuGrain #withinDay 折棒按昨天损失、今天补充来解读时长。
-- 将出发日和报告日分开，不能单凭“明天运到”确定实际耗时。
def grainEstimate (depart report expected : Nat) :=
  depart = report ∧ expected = report + 1

theorem oneDay {d r e} (h : grainEstimate d r e) : e - d = 1 := by
  rw [h.1, h.2, Nat.add_sub_cancel_left]

-- #westernDays #westernPortal #westernEdit #westernTwenty
inductive Travel where
  | broadcast | reviewed | portal

inductive Estimate where
  | atLeastTwenty | several | underOne

def west : Travel → Estimate
  | .broadcast => .atLeastTwenty
  | .reviewed => .several
  | .portal => .underOne

theorem distinctVersions : west .broadcast ≠ west .reviewed := by
  intro same
  cases same

-- #jingHeaven #guanException #jingCounter 只取“天下无敌”在荆襄失效的文字游戏。
def jing (inJing title immunity : Prop) := inJing → title → ¬ immunity

theorem exceptionInJing {a b c} (h : jing a b c) (location : a) (title : b) :
    ¬ c := h location title

-- #xinyeYear #jingAge #xinyeClock 不从年龄未变推出荆州府永久停时。
def clocks (xinye jingOffice : Nat) := xinye = 1 ∧ jingOffice = 0

theorem differentReadings {a b} (h : clocks a b) : a ≠ b := by
  rw [h.1,h.2]
  decide

end Zhebang.Itineraries
