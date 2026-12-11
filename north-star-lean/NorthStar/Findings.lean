import NorthStar.Consistency
import NorthStar.Assumptions

/-!
# Findings

1. What the text alone determines about Israel versus China, India and the
   Gulf states: nothing about depth.
2. What it takes to get a conflict: two outside assumptions, both needed.
3. What the labeling implies if labels do track depth.
4. Two places where the document is too vague to decide a question.
-/

namespace NorthStar

/-! ## 1. The labels, as the document gives them -/

theorem israel_has_no_label : labels Actor.israel = [] := rfl
theorem china_is_labelled : hasLabel Actor.china = true := rfl
theorem india_is_labelled : hasLabel Actor.india = true := rfl
theorem gulf_is_labelled : hasLabel Actor.gulfStates = true := rfl

/-- Under the coding in `Vocabulary.lean`, Israel is the only actor the
document both leaves unlabelled and says nothing about on values or
interests. -/
theorem israel_only_silent : ∀ a : Actor, silentOn a = true → a = Actor.israel := by
  intro a h
  cases a <;> first | rfl | exact absurd h (by decide)

/-! ## 2. Without outside assumptions, Israel's place is undetermined -/

def lowIsrael : Actor → Nat
  | .israel => 0
  | _ => 1

def highIsrael : Actor → Nat
  | .israel => 5
  | _ => 1

/-- A world satisfying every commitment in which the relationship with Israel
is shallower than with China, India and the Gulf states. -/
theorem israel_can_be_shallower :
    Commitments (modelOf 1 1 lowIsrael lowIsrael) ∧
    (modelOf 1 1 lowIsrael lowIsrael).depth Actor.israel
      < (modelOf 1 1 lowIsrael lowIsrael).depth Actor.china ∧
    (modelOf 1 1 lowIsrael lowIsrael).depth Actor.israel
      < (modelOf 1 1 lowIsrael lowIsrael).depth Actor.india ∧
    (modelOf 1 1 lowIsrael lowIsrael).depth Actor.israel
      < (modelOf 1 1 lowIsrael lowIsrael).depth Actor.gulfStates :=
  ⟨modelOf_satisfies 1 1 lowIsrael lowIsrael, by decide, by decide, by decide⟩

/-- A world satisfying every commitment in which the relationship with Israel
is deeper than with China, India and the Gulf states. -/
theorem israel_can_be_deeper :
    Commitments (modelOf 1 1 highIsrael highIsrael) ∧
    (modelOf 1 1 highIsrael highIsrael).depth Actor.china
      < (modelOf 1 1 highIsrael highIsrael).depth Actor.israel ∧
    (modelOf 1 1 highIsrael highIsrael).depth Actor.india
      < (modelOf 1 1 highIsrael highIsrael).depth Actor.israel ∧
    (modelOf 1 1 highIsrael highIsrael).depth Actor.gulfStates
      < (modelOf 1 1 highIsrael highIsrael).depth Actor.israel :=
  ⟨modelOf_satisfies 1 1 highIsrael highIsrael, by decide, by decide, by decide⟩

/-- The commitments alone do not fix whether Israel's relationship is deeper
or shallower than China's. -/
theorem israel_depth_undetermined :
    (∃ w : World, Commitments w ∧ w.depth Actor.israel < w.depth Actor.china) ∧
    (∃ w : World, Commitments w ∧ w.depth Actor.china < w.depth Actor.israel) :=
  ⟨⟨modelOf 1 1 lowIsrael lowIsrael,
      israel_can_be_shallower.1, israel_can_be_shallower.2.1⟩,
   ⟨modelOf 1 1 highIsrael highIsrael,
      israel_can_be_deeper.1, israel_can_be_deeper.2.1⟩⟩

/-! ## 3. A conflict needs two outside assumptions, and both are necessary -/

/-- With A1 (labels track depth) and A2 (Israel shares at least as much as a
labelled actor `x`), the calibration commitment is violated. -/
theorem conflict_needs_two_assumptions (w : World) (x : Actor)
    (hx : hasLabel x = true)
    (c : Commitments w)
    (a1 : Assumptions.LabelTracksDepth w)
    (a2 : Assumptions.IsraelSharesAtLeastAsMuchAs w x) : False :=
  have h1 : w.depth x ≤ w.depth Actor.israel :=
    c.calibration x Actor.israel a2.valuesLe a2.interestsLe
  have h2 : w.depth Actor.israel < w.depth x :=
    a1.tracks x Actor.israel hx rfl
  Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h2 h1)

theorem conflict_china (w : World) (c : Commitments w)
    (a1 : Assumptions.LabelTracksDepth w)
    (a2 : Assumptions.IsraelSharesAtLeastAsMuchAs w Actor.china) : False :=
  conflict_needs_two_assumptions w Actor.china rfl c a1 a2

theorem conflict_india (w : World) (c : Commitments w)
    (a1 : Assumptions.LabelTracksDepth w)
    (a2 : Assumptions.IsraelSharesAtLeastAsMuchAs w Actor.india) : False :=
  conflict_needs_two_assumptions w Actor.india rfl c a1 a2

theorem conflict_gulf (w : World) (c : Commitments w)
    (a1 : Assumptions.LabelTracksDepth w)
    (a2 : Assumptions.IsraelSharesAtLeastAsMuchAs w Actor.gulfStates) : False :=
  conflict_needs_two_assumptions w Actor.gulfStates rfl c a1 a2

def labelTracking (a : Actor) : Nat := if hasLabel a then 1 else 0

/-- A1 on its own is compatible with the commitments. -/
theorem a1_alone_is_consistent :
    Assumptions.LabelTracksDepth (modelOf 1 1 labelTracking labelTracking) where
  tracks := by
    intro a b ha hb
    cases a <;> cases b <;> first | exact absurd ha (by decide) | exact absurd hb (by decide) | decide

/-- A2 on its own (here for China) is compatible with the commitments. -/
theorem a2_alone_is_consistent :
    Assumptions.IsraelSharesAtLeastAsMuchAs
      (modelOf 1 1 highIsrael highIsrael) Actor.china :=
  ⟨by decide, by decide⟩

/-! ## 4. What the labeling implies if labels do track depth -/

/-- If the commitments hold and labels track depth (A1), then for every
labelled actor `x`, Israel shares strictly less than `x` on values or strictly
less on interests. So under A1 the document's labeling carries an unstated
ranking claim about Israel relative to China, India and the Gulf states. -/
theorem implicit_ranking (w : World) (c : Commitments w)
    (a1 : Assumptions.LabelTracksDepth w) (x : Actor) (hx : hasLabel x = true) :
    w.sharedValues Actor.israel < w.sharedValues x ∨
    w.sharedInterests Actor.israel < w.sharedInterests x := by
  cases Nat.lt_or_ge (w.sharedValues Actor.israel) (w.sharedValues x) with
  | inl h => exact Or.inl h
  | inr hv =>
    cases Nat.lt_or_ge (w.sharedInterests Actor.israel) (w.sharedInterests x) with
    | inl h => exact Or.inr h
    | inr hi =>
      exact False.elim (conflict_needs_two_assumptions w x hx c a1 ⟨hv, hi⟩)

/-! ## 5. Vagueness: the values-versus-interests weighting -/

def tradeoffValues : Actor → Nat
  | .china => 0
  | .europe => 2
  | _ => 1

def tradeoffInterests : Actor → Nat
  | .china => 3
  | .europe => 1
  | _ => 1

/-- Hold the facts fixed: one actor is higher on shared values and lower on
shared interests than another (illustrative numbers). Weighting values gives
one depth ordering, weighting interests gives the opposite, and both worlds
satisfy every commitment. The document's "values-based realism" does not say
which weighting applies. -/
theorem weighting_undetermined :
    Commitments (modelOf 1 0 tradeoffValues tradeoffInterests) ∧
    Commitments (modelOf 0 1 tradeoffValues tradeoffInterests) ∧
    (modelOf 1 0 tradeoffValues tradeoffInterests).depth Actor.china
      < (modelOf 1 0 tradeoffValues tradeoffInterests).depth Actor.europe ∧
    (modelOf 0 1 tradeoffValues tradeoffInterests).depth Actor.europe
      < (modelOf 0 1 tradeoffValues tradeoffInterests).depth Actor.china :=
  ⟨modelOf_satisfies 1 0 tradeoffValues tradeoffInterests,
   modelOf_satisfies 0 1 tradeoffValues tradeoffInterests,
   by decide, by decide⟩

/-! ## 6. Vagueness: "most important" versus "overly reliant" -/

/-- The U.S. passages ("most important bilateral relationship", p.12) and the
no-over-reliance passages (pp.1, 7) collide only under A3, a definition of
"overly reliant" the document does not give. Without A3 they are consistent
(see `consistent`). -/
theorem us_tension_needs_assumption (w : World) (c : Commitments w)
    (a3 : Assumptions.MostImportantMeansOverReliant w) : False :=
  c.noOverReliance Actor.unitedStates
    (a3.reliant Actor.unitedStates c.usMostImportant)

end NorthStar
