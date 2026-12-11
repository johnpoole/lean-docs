/-!
# One interface for each document's policy language (lean-docs issue 4)

Each document says, in its own words, how firm "must", "should" and the rest
are. A type class gives one interface with an instance per document, so a
theorem about policy language is stated once and holds for every document
that has an instance.

* Calgary Plan, page 5: must, should and may are defined.
* Guidebook for Great Communities, policy 4.4 m and n: "should" allows
  exceptions; "shall", "will", "must" and "require" allow none. "May" is not
  defined.
* New Community Planning Guidebook: defines none of its words. As Appendix A
  of the Calgary Plan it is read with the plan's definitions.

Not part of the neutral pass. Hand-written.
-/

namespace CalgaryPlan.Language

inductive Word where
  | shall | must | will | require | should | may
  deriving DecidableEq, Repr

/-- How firm a word is, or `undefined` if the document does not say. -/
inductive Force where
  | required | expected | optional | undefined
  deriving DecidableEq, Repr

class PolicyLanguage (Doc : Type) where
  force : Word → Force

def forceIn (Doc : Type) [PolicyLanguage Doc] (w : Word) : Force := PolicyLanguage.force (Doc := Doc) w

/-- Tags naming the documents. -/
inductive CalgaryPlanDoc : Type
inductive GreatCommunitiesDoc : Type
inductive NewCommunityDoc : Type

instance : PolicyLanguage CalgaryPlanDoc where
  force
    | .must => .required
    | .should => .expected
    | .may => .optional
    | _ => .undefined

instance : PolicyLanguage GreatCommunitiesDoc where
  force
    | .shall => .required
    | .will => .required
    | .must => .required
    | .require => .required
    | .should => .expected
    | .may => .undefined

/-- Read as Appendix A, with the Calgary Plan's definitions. -/
instance : PolicyLanguage NewCommunityDoc where
  force w := forceIn CalgaryPlanDoc w

/-- What a policy of a given force demands. `inForce`: no exemption has been
demonstrated. An undefined word yields no demand that can be relied on. -/
def Binds (f : Force) (inForce situation demand : Prop) : Prop :=
  match f with
  | .required => situation → demand
  | .expected => situation → inForce → demand
  | .optional => True
  | .undefined => True

/-! ## Stated once, for any document -/

/-- In any document, whatever satisfies a firm word satisfies a "should"-type word. -/
theorem firm_implies_expected (Doc : Type) [PolicyLanguage Doc] (w1 w2 : Word)
    (h1 : forceIn Doc w1 = Force.required) (h2 : forceIn Doc w2 = Force.expected)
    (inForce situation demand : Prop) :
    Binds (forceIn Doc w1) inForce situation demand → Binds (forceIn Doc w2) inForce situation demand := by
  rw [h1, h2]
  intro h a _
  exact h a

/-- In any document, a firm word followed by "if feasible, X" is the same
policy as a "should"-type word followed by X. -/
theorem conditional_firm_is_expected (Doc : Type) [PolicyLanguage Doc] (w1 w2 : Word)
    (h1 : forceIn Doc w1 = Force.required) (h2 : forceIn Doc w2 = Force.expected)
    (feasible situation demand : Prop) :
    Binds (forceIn Doc w1) True situation (feasible → demand)
      ↔ Binds (forceIn Doc w2) feasible situation demand := by
  rw [h1, h2]
  constructor
  · intro h a f
    exact h a f
  · intro h a f
    exact h a f

/-! ## Used for two documents -/

/-- Calgary Plan: "must ... if feasible" is "should". -/
theorem calgary_plan_must_if_feasible (feasible situation demand : Prop) :
    Binds (forceIn CalgaryPlanDoc Word.must) True situation (feasible → demand)
      ↔ Binds (forceIn CalgaryPlanDoc Word.should) feasible situation demand :=
  conditional_firm_is_expected CalgaryPlanDoc Word.must Word.should rfl rfl feasible situation demand

/-- Guidebook for Great Communities: "shall ... if feasible" is "should". -/
theorem great_communities_shall_if_feasible (feasible situation demand : Prop) :
    Binds (forceIn GreatCommunitiesDoc Word.shall) True situation (feasible → demand)
      ↔ Binds (forceIn GreatCommunitiesDoc Word.should) feasible situation demand :=
  conditional_firm_is_expected GreatCommunitiesDoc Word.shall Word.should rfl rfl feasible situation demand

/-! ## Where the documents differ -/

/-- "Shall" and "will" are firm in the Guidebook for Great Communities and
have no defined force in the Calgary Plan. "May" is the reverse. -/
theorem same_word_different_force :
    forceIn GreatCommunitiesDoc Word.shall = Force.required ∧ forceIn CalgaryPlanDoc Word.shall = Force.undefined
    ∧ forceIn GreatCommunitiesDoc Word.will = Force.required ∧ forceIn CalgaryPlanDoc Word.will = Force.undefined
    ∧ forceIn GreatCommunitiesDoc Word.may = Force.undefined ∧ forceIn CalgaryPlanDoc Word.may = Force.optional := by
  decide

/-- The New Community Planning Guidebook's main firm word is "shall". Read as
Appendix A under the plan's definitions, "shall" has no defined force. -/
theorem appendix_shall_has_no_defined_force :
    forceIn NewCommunityDoc Word.shall = Force.undefined := by decide

end CalgaryPlan.Language
