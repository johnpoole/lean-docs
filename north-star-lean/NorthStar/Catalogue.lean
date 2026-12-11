/-!
# Neutral catalogue: every commitment in the document, in page order

This file does not test any question chosen in advance. It lists every
sentence in the document where Canada says it "will" do something, plus the
handful of normative statements phrased another way (for example "does not
signal endorsement"), in the order they appear. Each entry records its printed
page, a short quote, and its logical form.

Logical forms are propositional. A plain commitment ("Canada will do X") is a
single atom numbered by its entry. Only conditionals ("where interests
diverge, we will ...") and negative statements ("not isolation") have more
structure, and they use the named atoms in `Atom`.

Limits of this pass, stated up front:
* Each plain commitment gets its own atom, so it is treated as logically
  independent of the others. Two positive commitments that pull against each
  other in practice (for example, competing for the same budget) do not show
  up as a contradiction at this level. Seeing that requires assumptions about
  what the words mean, and choosing those assumptions is a judgment.
* Deciding what counts as a commitment, and where a sentence starts and ends,
  was done by hand.
* Sentences using "will" to predict or describe (for example "Greater
  strategic autonomy will make Canada more resilient") are not commitments and
  are left out. They are listed in README.md.
-/

namespace NorthStar

/-- Propositional formulas over numbered atoms. -/
inductive Formula where
  | atom (n : Nat)
  | neg (f : Formula)
  | conj (a b : Formula)
  | imp (a b : Formula)

namespace Formula

/-- Truth value of a formula under a valuation of the atoms. -/
def eval (v : Nat → Bool) : Formula → Bool
  | .atom n => v n
  | .neg f => !(eval v f)
  | .conj a b => eval v a && eval v b
  | .imp a b => !(eval v a) || eval v b

/-- A formula is positive when it contains no negation and no conditional. -/
def positive : Formula → Bool
  | .atom _ => true
  | .neg _ => false
  | .conj a b => positive a && positive b
  | .imp _ _ => false

def hasNeg : Formula → Bool
  | .atom _ => false
  | .neg _ => true
  | .conj a b => hasNeg a || hasNeg b
  | .imp a b => hasNeg a || hasNeg b

def hasImp : Formula → Bool
  | .atom _ => false
  | .neg f => hasImp f
  | .conj a b => hasImp a || hasImp b
  | .imp _ _ => true

/-- Atoms occurring with polarity `want`, where `cur` is the polarity of the
position being read. Negation and the left side of a conditional flip it. -/
def occ (want : Bool) : Formula → Bool → List Nat
  | .atom n, cur => if want == cur then [n] else []
  | .neg f, cur => occ want f (!cur)
  | .conj a b, cur => occ want a cur ++ occ want b cur
  | .imp a b, cur => occ want a (!cur) ++ occ want b cur

end Formula

/-! Named atoms used by the conditional and negative statements. Plain
commitments use their own entry number as their atom. -/
namespace Atom

def isolated : Nat := 901
def overlyReliant : Nat := 902
def signalsEndorsement : Nat := 903
def abandonsRuleOfLaw : Nat := 904
def spreadsThin : Nat := 905
def interestsAlign : Nat := 910
def deepensCooperation : Nat := 911
def interestsDiverge : Nat := 912
def remainsEngaged : Nat := 913
def maintainsGuardrails : Nat := 914
def valuesDiffer : Nat := 915
def differencesSignificant : Nat := 916
def interestsAtStake : Nat := 917
def usInterestsAlign : Nat := 918
def jointInitiativesWithUS : Nat := 919
def usInterestsDiverge : Nat := 920
def advancesCanadianPriorities : Nat := 921
def mutualInterestWithMiddlePowers : Nat := 922
def investsTogether : Nat := 923
def strengthensRuleOfLaw : Nat := 924
end Atom

structure Entry where
  /-- Position in the catalogue, in document order. -/
  num : Nat
  /-- Printed page number. -/
  page : Nat
  /-- True when the sentence uses "will" as a commitment. False for normative
  statements phrased another way and for stated targets. -/
  will : Bool
  /-- A short quote identifying the sentence. -/
  quote : String
  form : Formula
  /-- The commitment states a number. -/
  hasNumber : Bool
  /-- The commitment states a date or deadline. -/
  hasDate : Bool
  /-- The commitment names a specific country, region or institution. -/
  namesCounterpart : Bool

def catalogue : List Entry := [
  { num := 1, page := 1, will := false,
    quote := "nor can Canada afford to be overly reliant on any one partner",
    form := Formula.neg (Formula.atom Atom.overlyReliant),
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 2, page := 2, will := true,
    quote := "We will diversify our international relationships.",
    form := Formula.atom 2,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 3, page := 2, will := true,
    quote := "We will expand strategic cooperation with trusted partners in eight strategic capabilities",
    form := Formula.atom 3,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 4, page := 2, will := true,
    quote := "we will mobilise our partners to address shared global challenges",
    form := Formula.atom 4,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 5, page := 2, will := true,
    quote := "Canada will remain a reliable partner committed to multilateral institutions, international law, human rights",
    form := Formula.atom 5,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 6, page := 3, will := true,
    quote := "We will draw on every source of Canadian power",
    form := Formula.atom 6,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 7, page := 3, will := true,
    quote := "We will construct a dense web of relationships and coalitions that protect and empower Canada.",
    form := Formula.atom 7,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 8, page := 3, will := true,
    quote := "We will calibrate our engagement according to mutual objectives and trust.",
    form := Formula.atom 8,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 9, page := 3, will := true,
    quote := "Where interests align, we will deepen cooperation",
    form := Formula.imp (Formula.atom Atom.interestsAlign) (Formula.atom Atom.deepensCooperation),
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 10, page := 3, will := true,
    quote := "where they diverge, we will remain engaged to advance Canadian interests, managing risks with guardrails",
    form := Formula.imp (Formula.atom Atom.interestsDiverge) (Formula.conj (Formula.atom Atom.remainsEngaged) (Formula.atom Atom.maintainsGuardrails)),
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 11, page := 4, will := true,
    quote := "Canada will build new partnerships and deepen its long-standing relationships with allies",
    form := Formula.atom 11,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 12, page := 4, will := true,
    quote := "We will bring Canada's capabilities to trusted partners",
    form := Formula.atom 12,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 13, page := 4, will := true,
    quote := "We will deepen cooperation with key partners across the strategic capabilities",
    form := Formula.atom 13,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 14, page := 4, will := true,
    quote := "we will strengthen our capacity to produce, innovate, and compete",
    form := Formula.atom 14,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 15, page := 4, will := true,
    quote := "Canada will pursue practical outcomes through variable geometry",
    form := Formula.atom 15,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 16, page := 4, will := true,
    quote := "We will work with countries willing and able to combine complementary strengths",
    form := Formula.atom 16,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 17, page := 5, will := false,
    quote := "best built through engagement and partnerships - not isolation",
    form := Formula.neg (Formula.atom Atom.isolated),
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 18, page := 5, will := false,
    quote := "The answer is not to abandon the rule of law, but to strengthen it",
    form := Formula.conj (Formula.neg (Formula.atom Atom.abandonsRuleOfLaw)) (Formula.atom Atom.strengthensRuleOfLaw),
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 19, page := 5, will := false,
    quote := "Engagement with states whose values may differ from our own does not signal endorsement",
    form := Formula.imp (Formula.conj (Formula.atom Atom.valuesDiffer) (Formula.atom Atom.remainsEngaged)) (Formula.neg (Formula.atom Atom.signalsEndorsement)),
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 20, page := 5, will := true,
    quote := "Canada will calibrate the depth of its relationships according to shared interests and values.",
    form := Formula.atom 20,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 21, page := 5, will := true,
    quote := "Canada will use the right tool for the task at hand.",
    form := Formula.atom 21,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 22, page := 5, will := true,
    quote := "Canada will build trust through solving problems and delivering results on global issues",
    form := Formula.atom 22,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 23, page := 7, will := false,
    quote := "Greater strategic autonomy does not mean isolation.",
    form := Formula.neg (Formula.atom Atom.isolated),
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 24, page := 7, will := true,
    quote := "Canada will leverage these assets to build durable partnerships",
    form := Formula.atom 24,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 25, page := 8, will := true,
    quote := "Canada will supply partners with the resources, clean technologies, and nuclear expertise they need",
    form := Formula.atom 25,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 26, page := 9, will := true,
    quote := "We will deliberately harness these strategic resources to open doors, build partnerships",
    form := Formula.atom 26,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 27, page := 9, will := true,
    quote := "Canada's foreign policy will bring the full range of diplomatic, economic, development, and security tools to bear",
    form := Formula.atom 27,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 28, page := 10, will := true,
    quote := "Canada will construct a web of ties that protect and empower our country.",
    form := Formula.atom 28,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 29, page := 10, will := true,
    quote := "we will prioritise and deepen bilateral relationships that strengthen Canada's capabilities",
    form := Formula.atom 29,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 30, page := 10, will := true,
    quote := "We will build our broadest and deepest partnerships with countries that share our values and interests.",
    form := Formula.atom 30,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 31, page := 10, will := true,
    quote := "Where differences are significant and our interests are at stake, we will engage with other states in the national interest",
    form := Formula.imp (Formula.conj (Formula.atom Atom.differencesSignificant) (Formula.atom Atom.interestsAtStake)) (Formula.conj (Formula.atom Atom.remainsEngaged) (Formula.atom Atom.maintainsGuardrails)),
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 32, page := 10, will := true,
    quote := "We will realign the number, location, and capacity of our missions abroad",
    form := Formula.atom 32,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 33, page := 10, will := true,
    quote := "We will also modernise our foreign service",
    form := Formula.atom 33,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 34, page := 10, will := true,
    quote := "Canada's international network will pivot to better support Canadian institutional investors and businesses",
    form := Formula.atom 34,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 35, page := 10, will := true,
    quote := "we will deepen cooperation with our European partners",
    form := Formula.atom 35,
    hasNumber := false, hasDate := false, namesCounterpart := true },
  { num := 36, page := 10, will := true,
    quote := "we will strengthen our relationship with the European Union",
    form := Formula.atom 36,
    hasNumber := false, hasDate := false, namesCounterpart := true },
  { num := 37, page := 10, will := true,
    quote := "Canada will diversify trade and investment, enhance economic resilience, strengthen critical supply chains",
    form := Formula.atom 37,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 38, page := 10, will := true,
    quote := "Canada will deepen ties with trusted partners, such as India",
    form := Formula.atom 38,
    hasNumber := false, hasDate := false, namesCounterpart := true },
  { num := 39, page := 10, will := true,
    quote := "we will pursue ambitious partnerships across critical sectors with partners that share our values",
    form := Formula.atom 39,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 40, page := 11, will := true,
    quote := "Canada will also engage with those with whom we have differences while maintaining appropriate guardrails.",
    form := Formula.conj (Formula.atom Atom.remainsEngaged) (Formula.atom Atom.maintainsGuardrails),
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 41, page := 11, will := true,
    quote := "We will deepen cooperation with India",
    form := Formula.atom 41,
    hasNumber := false, hasDate := false, namesCounterpart := true },
  { num := 42, page := 11, will := true,
    quote := "We will also maintain a high-level dialogue on national security.",
    form := Formula.atom 42,
    hasNumber := false, hasDate := false, namesCounterpart := true },
  { num := 43, page := 11, will := true,
    quote := "Canada will focus on pragmatic engagement in areas of mutual interest",
    form := Formula.atom 43,
    hasNumber := false, hasDate := false, namesCounterpart := true },
  { num := 44, page := 11, will := true,
    quote := "Canada will remain clear-eyed about where values and interests diverge and will maintain appropriate domestic guardrails",
    form := Formula.atom 44,
    hasNumber := false, hasDate := false, namesCounterpart := true },
  { num := 45, page := 11, will := true,
    quote := "Canada will deepen engagement with the region",
    form := Formula.atom 45,
    hasNumber := false, hasDate := false, namesCounterpart := true },
  { num := 46, page := 12, will := true,
    quote := "Canada will work to advance a negotiated two-state solution and address actions that undermine peace.",
    form := Formula.atom 46,
    hasNumber := false, hasDate := false, namesCounterpart := true },
  { num := 47, page := 12, will := true,
    quote := "we will deepen partnerships across the continent",
    form := Formula.atom 47,
    hasNumber := false, hasDate := false, namesCounterpart := true },
  { num := 48, page := 12, will := true,
    quote := "We will advance trade and investment in sectors of shared interest",
    form := Formula.atom 48,
    hasNumber := false, hasDate := false, namesCounterpart := true },
  { num := 49, page := 12, will := true,
    quote := "Canada will strengthen engagement with key continental institutions",
    form := Formula.atom 49,
    hasNumber := false, hasDate := false, namesCounterpart := true },
  { num := 50, page := 12, will := true,
    quote := "Canada will build on its extensive network of free trade agreements and work with partners across the hemisphere",
    form := Formula.atom 50,
    hasNumber := false, hasDate := false, namesCounterpart := true },
  { num := 51, page := 12, will := true,
    quote := "Canada will scale up efforts to address transnational challenges like organised crime and irregular migration",
    form := Formula.atom 51,
    hasNumber := false, hasDate := false, namesCounterpart := true },
  { num := 52, page := 12, will := true,
    quote := "Canada will expand trusted partnerships, including with Mexico",
    form := Formula.atom 52,
    hasNumber := false, hasDate := false, namesCounterpart := true },
  { num := 53, page := 12, will := true,
    quote := "We will continue to build our deep historical ties with the Caribbean",
    form := Formula.atom 53,
    hasNumber := false, hasDate := false, namesCounterpart := true },
  { num := 54, page := 12, will := true,
    quote := "We will also work through the Organization of American States",
    form := Formula.atom 54,
    hasNumber := false, hasDate := false, namesCounterpart := true },
  { num := 55, page := 12, will := true,
    quote := "Canada will pursue greater diversification to safeguard our national interests.",
    form := Formula.atom 55,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 56, page := 12, will := true,
    quote := "We will continue to demonstrate that Canada is a reliable partner",
    form := Formula.atom 56,
    hasNumber := false, hasDate := false, namesCounterpart := true },
  { num := 57, page := 13, will := true,
    quote := "Where Canadian and U.S. interests align, we will develop joint initiatives in the Western Hemisphere",
    form := Formula.imp (Formula.atom Atom.usInterestsAlign) (Formula.atom Atom.jointInitiativesWithUS),
    hasNumber := false, hasDate := false, namesCounterpart := true },
  { num := 58, page := 13, will := true,
    quote := "Where our interests diverge, Canada will resolutely advance Canadian priorities and values.",
    form := Formula.imp (Formula.atom Atom.usInterestsDiverge) (Formula.atom Atom.advancesCanadianPriorities),
    hasNumber := false, hasDate := false, namesCounterpart := true },
  { num := 59, page := 13, will := true,
    quote := "Canada will strengthen relationships with key U.S. counterparts",
    form := Formula.atom 59,
    hasNumber := false, hasDate := false, namesCounterpart := true },
  { num := 60, page := 13, will := true,
    quote := "Canada will also advance transatlantic security and continental defence by investing in Arctic security and defence infrastructure",
    form := Formula.atom 60,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 61, page := 13, will := false,
    quote := "our ambition to catalyse $1 trillion in investment over the next five years",
    form := Formula.atom 61,
    hasNumber := true, hasDate := true, namesCounterpart := false },
  { num := 62, page := 13, will := false,
    quote := "double non-U.S. goods and services exports to $600 billion annually by 2035",
    form := Formula.atom 62,
    hasNumber := true, hasDate := true, namesCounterpart := false },
  { num := 63, page := 13, will := true,
    quote := "Together, they will support Canadian firms pursuing high-impact transactions",
    form := Formula.atom 63,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 64, page := 14, will := true,
    quote := "Canada will also work through multilateral and plurilateral initiatives",
    form := Formula.atom 64,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 65, page := 14, will := true,
    quote := "Canada will work with trusted partners to build a more just, stable, and prosperous order.",
    form := Formula.atom 65,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 66, page := 14, will := true,
    quote := "We will continue to stand up for cooperative international action by prioritising institutions that are effective platforms",
    form := Formula.atom 66,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 67, page := 14, will := true,
    quote := "Canada will rally support and leverage its expertise to ensure AI is developed responsibly",
    form := Formula.atom 67,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 68, page := 14, will := true,
    quote := "Our approach to multilateralism will remain grounded in our values.",
    form := Formula.atom 68,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 69, page := 14, will := true,
    quote := "We will work to uphold international law, human rights and fundamental freedoms",
    form := Formula.atom 69,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 70, page := 14, will := true,
    quote := "We will engage constructively with countries that do not share all our values",
    form := Formula.atom 70,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 71, page := 15, will := true,
    quote := "Canada will work with partners to develop collective economic security mechanisms.",
    form := Formula.atom 71,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 72, page := 15, will := true,
    quote := "Canada will pursue similar arrangements with countries that face shared vulnerabilities or bring complementary strengths",
    form := Formula.atom 72,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 73, page := 15, will := true,
    quote := "Canada will join with partners to accelerate global emissions reductions, mobilise climate finance",
    form := Formula.atom 73,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 74, page := 15, will := true,
    quote := "Canada will translate global climate commitments into tangible results.",
    form := Formula.atom 74,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 75, page := 15, will := true,
    quote := "Canada will expand a growing network of purpose-built partnerships",
    form := Formula.atom 75,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 76, page := 15, will := true,
    quote := "Canada will continue to work on specific agendas within existing institutions",
    form := Formula.atom 76,
    hasNumber := false, hasDate := false, namesCounterpart := true },
  { num := 77, page := 15, will := true,
    quote := "we will strengthen the defence and security capabilities needed to protect the Canadian territory",
    form := Formula.atom 77,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 78, page := 15, will := true,
    quote := "Foreign policy will help build the partnerships and international arrangements",
    form := Formula.atom 78,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 79, page := 15, will := true,
    quote := "Canada will deepen cooperation with allies and trusted partners across defence production, intelligence, cyber, space",
    form := Formula.atom 79,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 80, page := 15, will := true,
    quote := "we will increase our reach and support practical cooperation on urgent priorities",
    form := Formula.atom 80,
    hasNumber := false, hasDate := false, namesCounterpart := true },
  { num := 81, page := 16, will := true,
    quote := "Canada will work with the United States, through NORAD and beyond, to strengthen continental defence",
    form := Formula.atom 81,
    hasNumber := false, hasDate := false, namesCounterpart := true },
  { num := 82, page := 16, will := true,
    quote := "Canada will work with its Arctic allies, alongside Indigenous partners and Northerners",
    form := Formula.atom 82,
    hasNumber := false, hasDate := false, namesCounterpart := true },
  { num := 83, page := 16, will := true,
    quote := "Canada will help promote hemispheric security by disrupting illegal drug trafficking and transnational organised crime",
    form := Formula.atom 83,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 84, page := 16, will := true,
    quote := "Canada will work with partners to advance peace, resilience, and security in the Indo-Pacific region",
    form := Formula.atom 84,
    hasNumber := false, hasDate := false, namesCounterpart := true },
  { num := 85, page := 16, will := true,
    quote := "Canada will also help secure the strategic crescent that links the Canadian Arctic to the Baltic Sea.",
    form := Formula.atom 85,
    hasNumber := false, hasDate := false, namesCounterpart := true },
  { num := 86, page := 16, will := false,
    quote := "putting the country on a path to meeting NATO's 5% pledge by 2035",
    form := Formula.atom 86,
    hasNumber := true, hasDate := true, namesCounterpart := true },
  { num := 87, page := 17, will := true,
    quote := "Canada will continue to stand with Ukraine, now and in the future.",
    form := Formula.atom 87,
    hasNumber := false, hasDate := false, namesCounterpart := true },
  { num := 88, page := 17, will := false,
    quote := "our resources are finite and that they cannot be spread thinly across every issue",
    form := Formula.neg (Formula.atom Atom.spreadsThin),
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 89, page := 18, will := true,
    quote := "Canada will continue to direct its international assistance toward poverty reduction",
    form := Formula.atom 89,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 90, page := 18, will := true,
    quote := "we will explicitly support women and girls",
    form := Formula.atom 90,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 91, page := 18, will := true,
    quote := "Canada will remain a partner of choice in crises",
    form := Formula.atom 91,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 92, page := 18, will := true,
    quote := "Canada will work with partners to build solutions to common problems",
    form := Formula.atom 92,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 93, page := 18, will := true,
    quote := "Canada will focus on areas in which it has proven leadership, expertise, and comparative advantage",
    form := Formula.atom 93,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 94, page := 18, will := true,
    quote := "Canada will continue to provide life-saving humanitarian assistance, uphold international humanitarian law",
    form := Formula.atom 94,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 95, page := 18, will := true,
    quote := "Where we see mutual interests with other middle or emerging powers, we will find ways to invest together",
    form := Formula.imp (Formula.atom Atom.mutualInterestWithMiddlePowers) (Formula.atom Atom.investsTogether),
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 96, page := 18, will := true,
    quote := "We will continue to engage Canadians at home and those working and living abroad",
    form := Formula.atom 96,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 97, page := 19, will := true,
    quote := "Existing frameworks, including Canada's Indo-Pacific Strategy, Arctic Foreign Policy, and Africa Strategy, will be implemented in line with the agenda",
    form := Formula.atom 97,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 98, page := 19, will := true,
    quote := "will oversee the implementation of this policy",
    form := Formula.atom 98,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 99, page := 19, will := true,
    quote := "Global Affairs Canada will lead in connecting domestic interests to opportunities abroad",
    form := Formula.atom 99,
    hasNumber := false, hasDate := false, namesCounterpart := false },
  { num := 100, page := 19, will := true,
    quote := "will lead the capabilities within their mandates",
    form := Formula.atom 100,
    hasNumber := false, hasDate := false, namesCounterpart := false }
]

def countIf (p : Entry → Bool) : List Entry → Nat
  | [] => 0
  | e :: es => (if p e then 1 else 0) + countIf p es

def collect (f : Formula → List Nat) : List Entry → List Nat
  | [] => []
  | e :: es => f e.form ++ collect f es

/-! ## Counts (computed by Lean from the catalogue) -/

/-- Number of entries. -/
theorem catalogue_size : catalogue.length = 100 := by decide +kernel

/-- Entries that use "will" as a commitment. -/
theorem count_will : countIf (fun e => e.will) catalogue = 91 := by decide +kernel

/-- Entries with no negation and no conditional. -/
theorem count_positive : countIf (fun e => e.form.positive) catalogue = 88 := by decide +kernel

/-- Entries containing a conditional. -/
theorem count_conditional : countIf (fun e => e.form.hasImp) catalogue = 7 := by decide +kernel

/-- Entries containing a negation. -/
theorem count_negative : countIf (fun e => e.form.hasNeg) catalogue = 6 := by decide +kernel

/-- Entries that state a number. -/
theorem count_with_number : countIf (fun e => e.hasNumber) catalogue = 3 := by decide +kernel

/-- Entries that state a date or deadline. -/
theorem count_with_date : countIf (fun e => e.hasDate) catalogue = 3 := by decide +kernel

/-- Entries that name a specific country, region or institution. -/
theorem count_naming_counterpart : countIf (fun e => e.namesCounterpart) catalogue = 29 := by decide +kernel

/-! ## Consistency of the whole catalogue -/

/-- The valuation under which Canada does everything it says it will, every
condition holds, and the five things the document rules out are false. -/
def intended (n : Nat) : Bool :=
  !(n == Atom.isolated || n == Atom.overlyReliant || n == Atom.signalsEndorsement
    || n == Atom.abandonsRuleOfLaw || n == Atom.spreadsThin)

def allSatisfied (v : Nat → Bool) : List Entry → Bool
  | [] => true
  | e :: es => e.form.eval v && allSatisfied v es

/-- Every entry in the catalogue is true under one valuation, so the
catalogue as formalized contains no contradiction. -/
theorem catalogue_satisfiable : allSatisfied intended catalogue = true := by
  decide +kernel

theorem false_ne_true_bool : ¬ (false = true) := by decide

theorem and_true_left : ∀ (x y : Bool), (x && y) = true → x = true
  | true, _, _ => rfl
  | false, _, h => h

theorem and_true_right : ∀ (x y : Bool), (x && y) = true → y = true
  | _, true, _ => rfl
  | true, false, h => h
  | false, false, h => h

theorem and_true_intro : ∀ (x y : Bool), x = true → y = true → (x && y) = true
  | true, true, _, _ => rfl
  | true, false, _, h => h
  | false, _, h, _ => h

/-- A positive formula is true when every atom is true. So any collection of
positive commitments, from this document or any other, is jointly
satisfiable: positive commitments cannot contradict one another at this
level. A contradiction needs a negation or a conditional. -/
theorem positive_true :
    ∀ f : Formula, f.positive = true → f.eval (fun _ => true) = true
  | .atom _, _ => rfl
  | .neg _, h => absurd h false_ne_true_bool
  | .imp _ _, h => absurd h false_ne_true_bool
  | .conj a b, h =>
    and_true_intro (Formula.eval (fun _ => true) a) (Formula.eval (fun _ => true) b)
      (positive_true a (and_true_left (Formula.positive a) (Formula.positive b) h))
      (positive_true b (and_true_right (Formula.positive a) (Formula.positive b) h))

/-! ## Where commitments can interact at all

An atom that occurs only positively, or only negatively, can never be the
source of a contradiction. Only atoms that occur both ways can. -/

def positiveOccurrences : List Nat := collect (fun f => f.occ true true) catalogue
def negativeOccurrences : List Nat := collect (fun f => f.occ false true) catalogue

def mixedPolarity : List Nat :=
  positiveOccurrences.filter (fun n => negativeOccurrences.contains n)

/-- Exactly one atom occurs with both polarities: "Canada remains engaged".
It is promised on pp.3, 10 and 11, and it is a condition of the p.5 statement
that engagement does not signal endorsement. Those uses do not conflict. -/
theorem only_engagement_is_mixed :
    (mixedPolarity.all (fun n => n == Atom.remainsEngaged) && !mixedPolarity.isEmpty) = true := by
  decide +kernel

end NorthStar
