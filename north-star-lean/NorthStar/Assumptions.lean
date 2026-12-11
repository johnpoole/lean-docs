import NorthStar.Commitments

/-!
# ASSUMPTIONS (not in the document)

Nothing in this file comes from the document. Each structure below is an
outside assumption that someone would have to add to get a definite result.
No theorem uses any of them unless it names it as an explicit hypothesis, so
it is always visible which results depend on which assumption.
-/

namespace NorthStar
namespace Assumptions

/-- ASSUMPTION A1 (label tracks depth). An actor the document gives a
partnership label has a strictly deeper relationship than an actor it gives
none. The document never says its labels reflect depth; this is the natural
reading, but it is a reading. -/
structure LabelTracksDepth (w : World) : Prop where
  tracks : ∀ a b : Actor,
    hasLabel a = true → hasLabel b = false → w.depth b < w.depth a

/-- ASSUMPTION A2 (an outside factual premise). Israel shares Canada's values
at least as much as actor `x` does, and shares Canada's interests at least as
much as `x` does. The document says nothing either way about Israel's values
or interests. This premise is contested in public debate and is included only
to show what follows if it is added. -/
structure IsraelSharesAtLeastAsMuchAs (w : World) (x : Actor) : Prop where
  valuesLe : w.sharedValues x ≤ w.sharedValues Actor.israel
  interestsLe : w.sharedInterests x ≤ w.sharedInterests Actor.israel

/-- ASSUMPTION A3 (deliberately strong). Whichever relationship is strictly
the most important is one Canada is overly reliant on. The document does not
define "overly reliant"; this shows what definition would make the U.S.
passages collide. -/
structure MostImportantMeansOverReliant (w : World) : Prop where
  reliant : ∀ a : Actor,
    (∀ b : Actor, b ≠ a → w.importance b < w.importance a) → w.overlyReliantOn a

end Assumptions
end NorthStar
