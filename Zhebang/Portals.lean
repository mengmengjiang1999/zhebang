namespace Zhebang.Portals

-- #meiLink #xinLink #lakeLink #jingSouth #jingArrival #balingReturn
-- 各期提出的局部假说，不拼成同时开放的地图。“之间”不指定哪边可回程。
inductive Proposal where
  | between (a b : String)
  | directed (src dst : String)
  | roundTrip (base destination : String)

def supports (edge : String → String → Prop) : Proposal → Prop
  | .between a b => edge a b ∨ edge b a
  | .directed a b => edge a b
  | .roundTrip a b => edge a b ∧ edge b a

def examples (base : String) : List Proposal :=
  [.between "长安" "郿坞", .between "新野" "襄阳", .directed "洞庭湖" "鄱阳湖",
   .directed "许昌" "荆南四郡", .roundTrip base "巴陵"]

theorem returnTrip {base} {edges : Proposal → String → String → Prop}
    (h : ∀ p ∈ examples base, supports (edges p) p) :
    let route := edges (.roundTrip base "巴陵")
    route base "巴陵" ∧ route "巴陵" base :=
  h (.roundTrip base "巴陵") (by simp [examples])

-- #farExit #outsideXu 目的地与落点可分开，剩余路程不等于整条路线长度。
def offset (remaining : Nat) := remaining > 0

theorem outside {n} (h : offset n) : n ≠ 0 := Nat.ne_of_gt h

-- #hubMove #fanChoice 只在采纳“迁到樊城”的假说时考察两种备选出口。
inductive Target where
  | jiangdong | hanzhong

def fanHub (route : Target → Prop) := route .jiangdong ∧ route .hanzhong

theorem destinations {route} (h : fanHub route) (target : Target) : route target := by
  cases target
  · exact h.1
  · exact h.2

-- #fixedPoint #unlockGate 未指定触发地点，不强行认定它就是街亭。
def unlock (atPoint toChangan : Nat → Prop) := ∀ t, atPoint t → toChangan t

theorem locked {p gate} (h : unlock p gate) {t} (closed : ¬ gate t) : ¬ p t :=
  fun reached => closed (h t reached)

end Zhebang.Portals
