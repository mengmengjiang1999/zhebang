import Std
namespace Zhebang.People

-- 期号按语料目录排序。记录的是提及，不是剧中出场、生卒或真实身份。
inductive Kind | observation | theory | conjecture | audience deriving DecidableEq

structure Claim where
  kind : Kind
  anchor : String
  episode : String
  summary : String

structure Profile where
  name : String
  forms : List String
  commentary : Nat
  dialogue : Nat
  episodes : Nat
  firstEpisode : String
  lastEpisode : String
  sampleEpisode : String
  sampleTime : String
  claims : List Claim
  supported : 0 < episodes ∧ episodes ≤ commentary + dialogue

def MentionedByAuthor (p : Profile) := 0 < p.commentary
def OnlyDialogue (p : Profile) := p.commentary = 0

theorem sourceExists (p : Profile) : MentionedByAuthor p ∨ 0 < p.dialogue := by
  obtain ⟨h,k⟩ := p.supported
  unfold MentionedByAuthor
  omega

theorem originalOnly {p : Profile} (h : OnlyDialogue p) :
    0 < p.dialogue ∧ ¬ MentionedByAuthor p := by
  obtain ⟨a,b⟩ := p.supported
  unfold MentionedByAuthor
  unfold OnlyDialogue at h
  omega

end Zhebang.People
