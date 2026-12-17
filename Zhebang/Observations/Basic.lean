import Lean.Data.Name
import Zhebang.World

namespace Zhebang.Observations

-- 以下均为对史料的记录，不将人物的陈述或解说提升为世界公理。
inductive Category
  | geography | time | march | character | information | society | other
  deriving BEq, Repr

inductive Basis
  | dialogue | visualReport | commentary
  deriving BEq, Repr

inductive Bound
  | exact | over | under | about
  deriving BEq, Repr

structure Amount where
  bound : Bound
  value : Nat
  deriving Repr

inductive Period
  | day | night | dayNight | halfDay | month | year | shichen
  deriving BEq, Repr

structure Duration where
  quantity : Amount
  unit : Period
  deriving Repr

inductive TemporalRelation
  | before | sameDay | during | comparison
  deriving BEq, Repr

structure Geography where
  place : String
  relation : String
  reference : String
  bearing : Option World.Bearing
  distanceLi : Option Amount
  deriving Repr

structure Time where
  first : String
  second : String
  relation : TemporalRelation
  elapsed : Option Duration
  deriving Repr

inductive Movement
  | reported | ordered | expected | questioned
  deriving BEq, Repr

structure March where
  force : String
  status : Movement
  origin : Option String
  destination : Option String
  distanceLi : Option Amount
  duration : Option Duration
  dailyLi : Option Amount
  purpose : Option String
  deriving Repr

structure Character where
  person : String
  action : String
  detail : String
  deriving Repr

structure Information where
  sender : Option String
  recipient : Option String
  occasion : String
  message : String
  deriving Repr

structure Society where
  subject : String
  relation : String
  counterpart : String
  deriving Repr

structure Other where
  subject : String
  feature : String
  detail : String
  deriving Repr

inductive Detail
  | geography (value : Geography)
  | time (value : Time)
  | march (value : March)
  | character (value : Character)
  | information (value : Information)
  | society (value : Society)
  | other (value : Other)
  deriving Repr

def Detail.category : Detail → Category
  | .geography _ => .geography
  | .time _ => .time
  | .march _ => .march
  | .character _ => .character
  | .information _ => .information
  | .society _ => .society
  | .other _ => .other

structure Source where
  episode : String
  firstLine : Nat
  lastLine : Nat
  videoTime : String
  videoUrl : String
  deriving Repr

structure Citation where
  source : Source
  text : String
  deriving Repr

structure Theory where
  title : String
  model : Lean.Name
  representative : Lean.Name
  citations : List Citation
  deriving Repr

structure Record where
  basis : Basis
  detail : Detail
  deriving Repr

structure Observation where
  id : String
  source : Source
  basis : Basis
  summary : String
  primaryDetail : Record
  additional : List Record
  theories : List Theory
  deriving Repr

def Observation.details (o : Observation) := o.primaryDetail :: o.additional

def Observation.hasCategory (o : Observation) (c : Category) : Bool :=
  o.details.any fun d => d.detail.category == c

end Zhebang.Observations
