import NorthStar.Vocabulary

/-!
# The document's normative commitments

A `World` is one possible state of affairs: how deep each relationship is, how
far values and interests are shared, and so on. `Commitments w` says that the
world `w` satisfies every commitment formalized from the document.

Each field of `Commitments` plays the role of an axiom and cites its page and
a short quote. They are fields of a structure, not Lean `axiom` declarations,
for one reason: Lean cannot prove a set of `axiom`s consistent from the
inside, but it can prove a structure satisfiable by exhibiting a model. That
is how `Consistency.lean` checks for contradictions.
-/

namespace NorthStar

/-- The vocabulary needed to state the commitments. Every field is left
uninterpreted: the document does not define how to measure any of them. -/
structure World where
  /-- How deep Canada's relationship with an actor is. -/
  depth : Actor → Nat
  /-- Degree to which an actor shares Canada's values. -/
  sharedValues : Actor → Nat
  /-- Degree to which an actor shares Canada's interests. -/
  sharedInterests : Actor → Nat
  /-- How important the bilateral relationship is to Canada. -/
  importance : Actor → Nat
  /-- The actor's values differ from Canada's. -/
  valuesDiffer : Actor → Prop
  /-- Canada's interests align with the actor's (in at least some area). -/
  interestsAlign : Actor → Prop
  /-- Canada's interests diverge from the actor's (in at least some area). -/
  interestsDiverge : Actor → Prop
  /-- Canada engages with the actor. -/
  engages : Actor → Prop
  /-- Engagement signals endorsement of all the actor's policies. -/
  signalsEndorsement : Actor → Prop
  /-- Canada maintains "guardrails" with the actor. Undefined in the document. -/
  guardrails : Actor → Prop
  /-- Canada deepens cooperation with the actor. -/
  deepensCooperation : Actor → Prop
  /-- Canada is "overly reliant" on the actor. Undefined in the document. -/
  overlyReliantOn : Actor → Prop
  /-- Canada is isolated. -/
  isolated : Prop
  /-- Canada diversifies its partnerships in a given area (areas are indexed
  abstractly; the document does not list them). -/
  diversifiesIn : Nat → Prop
  /-- Canada deepens collaboration with the United States in a given area. -/
  deepensWithUSIn : Nat → Prop
  /-- Canada works to advance a negotiated two-state solution. -/
  advancesTwoState : Prop
  /-- An action (indexed abstractly) undermines Israeli-Palestinian peace. The
  document does not say whose actions or which ones. -/
  underminesPeace : Nat → Prop
  /-- Canada addresses a given action. -/
  addresses : Nat → Prop

/-- The document's commitments, as constraints on a world. -/
structure Commitments (w : World) : Prop where
  /-- p.5: "Canada will calibrate the depth of its relationships according to
  shared interests and values." Supported by p.10: "We will build our broadest
  and deepest partnerships with countries that share our values and
  interests."

  READING NOTE: "calibrate" is formalized as the weakest ordering the two
  quotes support: an actor that shares at least as much on values AND at
  least as much on interests gets a relationship at least as deep. Nothing is
  said about actors that are higher on one and lower on the other, because
  the document gives no weighting. -/
  calibration : ∀ a b : Actor,
    w.sharedValues a ≤ w.sharedValues b →
    w.sharedInterests a ≤ w.sharedInterests b →
    w.depth a ≤ w.depth b
  /-- p.5: "Engagement with states whose values may differ from our own does
  not signal endorsement of all of their policies, positions or actions." -/
  noEndorsement : ∀ a : Actor,
    w.valuesDiffer a → w.engages a → ¬ w.signalsEndorsement a
  /-- p.3: "Where interests align, we will deepen cooperation". -/
  alignDeepen : ∀ a : Actor, w.interestsAlign a → w.deepensCooperation a
  /-- p.3: "where they diverge, we will remain engaged to advance Canadian
  interests, managing risks with guardrails." -/
  divergeEngage : ∀ a : Actor,
    w.interestsDiverge a → w.engages a ∧ w.guardrails a
  /-- p.12: "The United States is Canada's most important bilateral
  relationship". -/
  usMostImportant : ∀ a : Actor,
    a ≠ Actor.unitedStates → w.importance a < w.importance Actor.unitedStates
  /-- p.1: "nor can Canada afford to be overly reliant on any one partner";
  p.7: "unbeholden to any single country, company, or critical system". -/
  noOverReliance : ∀ a : Actor, ¬ w.overlyReliantOn a
  /-- p.5: "best built through engagement and partnerships - not isolation";
  p.7: "Greater strategic autonomy does not mean isolation." -/
  notIsolated : ¬ w.isolated
  /-- p.12: "it is possible for Canada to diversify partnerships in certain
  areas while deepening collaboration with the United States in others". -/
  diversifyAndDeepen : ∃ d e : Nat, w.diversifiesIn d ∧ w.deepensWithUSIn e
  /-- p.10: "we will deepen cooperation with our European partners". -/
  deepenEurope : w.deepensCooperation Actor.europe
  /-- p.11: "We will deepen cooperation with India". -/
  deepenIndia : w.deepensCooperation Actor.india
  /-- p.11: "Canada will focus on pragmatic engagement in areas of mutual
  interest ... and will maintain appropriate domestic guardrails". -/
  chinaEngageWithGuardrails :
    w.engages Actor.china ∧ w.guardrails Actor.china
  /-- p.11: "Canada will deepen engagement with the region" (Gulf states). -/
  engageGulf : w.engages Actor.gulfStates
  /-- p.12: "Canada will work to advance a negotiated two-state solution". -/
  twoState : w.advancesTwoState
  /-- p.12: "and address actions that undermine peace." -/
  addressUndermining : ∀ x : Nat, w.underminesPeace x → w.addresses x

end NorthStar
