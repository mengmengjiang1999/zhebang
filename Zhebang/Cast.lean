import Zhebang.People
import Zhebang.ThreeGuan
import Zhebang.Conversion
import Zhebang.Fate
import Zhebang.Scenes

namespace Zhebang.Cast
open People

-- 角色的检索词、在某个模型中的职责和具体剧情状态分开处理。
def linked (p : Profile) (key : String) : Bool :=
  p.claims.any (fun c => c.anchor == key)

def performer : ThreeGuan.Form → Option Profile
  | .«本体» => some «关羽»
  | .«文关羽» => some «孙乾»
  | .«武关羽» => some «周仓»
  | .«临时» _ => none

theorem identityAgrees (f : ThreeGuan.Form) :
    (performer f).map Profile.name = ThreeGuan.identity f := by
  cases f <;> rfl

theorem namedReturn {s : ThreeGuan.Story} {t} (h : ThreeGuan.Law s) (e : s.exitAt t) :
    ∀ p ∈ [«孙乾», «周仓»], ∃ f i, performer f = some p ∧ i < t ∧ s.recalled f i := by
  obtain ⟨⟨a,ha,sa⟩,⟨b,hb,sb⟩⟩ := ThreeGuan.needBoth h e
  intro p hp
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
  rcases hp with rfl | rfl
  · exact ⟨.«文关羽»,a,rfl,ha,sa⟩
  · exact ⟨.«武关羽»,b,rfl,hb,sb⟩

-- 限定“角色身份”模型只利用相应的切换事件；其他人物没有固定忠反默认值。
def xunEvents : String → Conversion.Persona → Conversion.Persona
  | "yellow" | "back" => Conversion.toggle
  | "lock" => Conversion.erode
  | _ => id

def replay (p : Profile) (init : Conversion.Persona) :=
  p.claims.foldl (fun state c => xunEvents c.anchor state) init

theorem xunFinal (n : Nat) :
    Conversion.play (replay «荀彧» ⟨.rebel,false⟩) n = ⟨.loyal,true⟩ := by
  exact Conversion.locked ⟨.rebel,false⟩ n

theorem noTransfer (init : Conversion.Persona) : replay «荀攸» init = init := rfl

def governor : Fate.Governor → Profile
  | .zhou => «周瑜»
  | .su => «鲁肃»
  | .meng => «吕蒙»
  | .xun => «陆逊»

def sees (o : Fate.Office) (p : Profile) (t : Nat) :=
  ∃ g, governor g = p ∧ o.sees g t

theorem fourGovernors {o} (h : Fate.Laws o) :
    ∀ p ∈ [«周瑜»,«鲁肃»,«吕蒙»,«陆逊»], ∃ t, sees o p t := by
  have each (g : Fate.Governor) : ∃ t, sees o (governor g) t := by
    obtain ⟨t,e⟩ := h.gift g
    exact ⟨t,g,rfl,e⟩
  intro p hp
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hp
  rcases hp with rfl | rfl | rfl | rfl
  · exact each .zhou
  · exact each .su
  · exact each .meng
  · exact each .xun

-- 直接从档案检验推论所引的证据能否找到。关联不代表采纳为真。
theorem actorLinks :
    linked «孙乾» "twoForms" ∧ linked «周仓» "twoForms" ∧ linked «关羽» "mergeGuan" ∧
    linked «荀彧» "lock" ∧ linked «孙权» "huoshou" ∧ linked «鲁肃» "auraSu" := by decide

theorem audienceOnly :
    «贾诩».claims.map Claim.kind = [.audience] ∧ «贾诩».commentary > 0 := by decide

end Zhebang.Cast
