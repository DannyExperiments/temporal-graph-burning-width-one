import Std

namespace PhaseB
/-- Phase B contains the element centers and their incidence relays.
The first relay coordinate is its set index. -/
inductive Vertex (I E : Type)
  | center (e : E)
  | relay (i : I) (e : E)
def element {I E} : Vertex I E → E
  | .center e | .relay _ e => e
inductive Contact {I E} : Vertex I E → Vertex I E → Prop
  | forward (i : I) (e : E) : Contact (.relay i e) (.center e)
  | reverse (i : I) (e : E) : Contact (.center e) (.relay i e)
inductive Reach {I E} (start : Vertex I E) : Vertex I E → Prop
  | stay : Reach start start
  | step {u v} : Reach start u → Contact u v → Reach start v

theorem component {I E} {a b : Vertex I E} (h : Reach a b) : element a = element b := by
  induction h with
  | stay => rfl
  | step _ h ih => cases h <;> exact ih

/-- If after phase A every reached relay has element in the chosen input
set, no sequence of phase-B contacts can introduce an outside element. -/
theorem element_confinement {I E : Type} (chosen : E → Prop) (starts : Vertex I E → Prop)
    (covered : ∀ v, starts v → chosen (element v)) {e : E}
    (path : ∃ a, starts a ∧ Reach a (.center e)) : chosen e := by
  obtain ⟨a, ha, hp⟩ := path
  have eqn : element a = e := component hp
  exact eqn ▸ covered a ha
#print axioms element_confinement
end PhaseB
