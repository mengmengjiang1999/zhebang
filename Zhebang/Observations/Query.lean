import Zhebang.Observations.Registry

namespace Zhebang.Observations

def findObservation (id : String) : Option Observation :=
  all.find? (·.id == id)

def byCategory (category : Category) : List Observation :=
  all.filter (·.hasCategory category)

def byTheory (title : String) : List Observation :=
  all.filter fun o => o.theories.any (·.title == title)

-- 多条理论可共用一个定义，按定义查询时保留全部相关场景。
def byModel (decl : Lean.Name) : List Observation :=
  all.filter fun o => o.theories.any (·.model == decl)

def bySource (episode : String) (line : Nat) : List Observation :=
  all.filter fun o =>
    o.source.episode == episode && o.source.firstLine <= line && line <= o.source.lastLine

def marches : List (String × March) :=
  all.flatMap fun o => o.details.filterMap fun r =>
    match r.detail with
    | .march m => some (o.id, m)
    | _ => none

end Zhebang.Observations
