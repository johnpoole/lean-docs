import os
# Generates NorthStar/Catalogue.lean and computes the statistics asserted in it.
A = dict(isolated=901, overlyReliant=902, signalsEndorsement=903, abandonsRuleOfLaw=904,
         spreadsThin=905, interestsAlign=910, deepensCooperation=911, interestsDiverge=912,
         remainsEngaged=913, maintainsGuardrails=914, valuesDiffer=915,
         differencesSignificant=916, interestsAtStake=917, usInterestsAlign=918,
         jointInitiativesWithUS=919, usInterestsDiverge=920, advancesCanadianPriorities=921,
         mutualInterestWithMiddlePowers=922, investsTogether=923, strengthensRuleOfLaw=924)
def at(n): return ('atom', n)
def neg(f): return ('neg', f)
def conj(a,b): return ('conj', a, b)
def imp(a,b): return ('imp', a, b)
P = None  # plain: own atom
# (page, will, quote, form, hasNumber, hasDate, namesCounterpart)
E = [
(1,False,"nor can Canada afford to be overly reliant on any one partner",neg(at('overlyReliant')),0,0,0),
(2,True,"We will diversify our international relationships.",P,0,0,0),
(2,True,"We will expand strategic cooperation with trusted partners in eight strategic capabilities",P,0,0,0),
(2,True,"we will mobilise our partners to address shared global challenges",P,0,0,0),
(2,True,"Canada will remain a reliable partner committed to multilateral institutions, international law, human rights",P,0,0,0),
(3,True,"We will draw on every source of Canadian power",P,0,0,0),
(3,True,"We will construct a dense web of relationships and coalitions that protect and empower Canada.",P,0,0,0),
(3,True,"We will calibrate our engagement according to mutual objectives and trust.",P,0,0,0),
(3,True,"Where interests align, we will deepen cooperation",imp(at('interestsAlign'),at('deepensCooperation')),0,0,0),
(3,True,"where they diverge, we will remain engaged to advance Canadian interests, managing risks with guardrails",imp(at('interestsDiverge'),conj(at('remainsEngaged'),at('maintainsGuardrails'))),0,0,0),
(4,True,"Canada will build new partnerships and deepen its long-standing relationships with allies",P,0,0,0),
(4,True,"We will bring Canada's capabilities to trusted partners",P,0,0,0),
(4,True,"We will deepen cooperation with key partners across the strategic capabilities",P,0,0,0),
(4,True,"we will strengthen our capacity to produce, innovate, and compete",P,0,0,0),
(4,True,"Canada will pursue practical outcomes through variable geometry",P,0,0,0),
(4,True,"We will work with countries willing and able to combine complementary strengths",P,0,0,0),
(5,False,"best built through engagement and partnerships - not isolation",neg(at('isolated')),0,0,0),
(5,False,"The answer is not to abandon the rule of law, but to strengthen it",conj(neg(at('abandonsRuleOfLaw')),at('strengthensRuleOfLaw')),0,0,0),
(5,False,"Engagement with states whose values may differ from our own does not signal endorsement",imp(conj(at('valuesDiffer'),at('remainsEngaged')),neg(at('signalsEndorsement'))),0,0,0),
(5,True,"Canada will calibrate the depth of its relationships according to shared interests and values.",P,0,0,0),
(5,True,"Canada will use the right tool for the task at hand.",P,0,0,0),
(5,True,"Canada will build trust through solving problems and delivering results on global issues",P,0,0,0),
(7,False,"Greater strategic autonomy does not mean isolation.",neg(at('isolated')),0,0,0),
(7,True,"Canada will leverage these assets to build durable partnerships",P,0,0,0),
(8,True,"Canada will supply partners with the resources, clean technologies, and nuclear expertise they need",P,0,0,0),
(9,True,"We will deliberately harness these strategic resources to open doors, build partnerships",P,0,0,0),
(9,True,"Canada's foreign policy will bring the full range of diplomatic, economic, development, and security tools to bear",P,0,0,0),
(10,True,"Canada will construct a web of ties that protect and empower our country.",P,0,0,0),
(10,True,"we will prioritise and deepen bilateral relationships that strengthen Canada's capabilities",P,0,0,0),
(10,True,"We will build our broadest and deepest partnerships with countries that share our values and interests.",P,0,0,0),
(10,True,"Where differences are significant and our interests are at stake, we will engage with other states in the national interest",imp(conj(at('differencesSignificant'),at('interestsAtStake')),conj(at('remainsEngaged'),at('maintainsGuardrails'))),0,0,0),
(10,True,"We will realign the number, location, and capacity of our missions abroad",P,0,0,0),
(10,True,"We will also modernise our foreign service",P,0,0,0),
(10,True,"Canada's international network will pivot to better support Canadian institutional investors and businesses",P,0,0,0),
(10,True,"we will deepen cooperation with our European partners",P,0,0,1),
(10,True,"we will strengthen our relationship with the European Union",P,0,0,1),
(10,True,"Canada will diversify trade and investment, enhance economic resilience, strengthen critical supply chains",P,0,0,0),
(10,True,"Canada will deepen ties with trusted partners, such as India",P,0,0,1),
(10,True,"we will pursue ambitious partnerships across critical sectors with partners that share our values",P,0,0,0),
(11,True,"Canada will also engage with those with whom we have differences while maintaining appropriate guardrails.",conj(at('remainsEngaged'),at('maintainsGuardrails')),0,0,0),
(11,True,"We will deepen cooperation with India",P,0,0,1),
(11,True,"We will also maintain a high-level dialogue on national security.",P,0,0,1),
(11,True,"Canada will focus on pragmatic engagement in areas of mutual interest",P,0,0,1),
(11,True,"Canada will remain clear-eyed about where values and interests diverge and will maintain appropriate domestic guardrails",P,0,0,1),
(11,True,"Canada will deepen engagement with the region",P,0,0,1),
(12,True,"Canada will work to advance a negotiated two-state solution and address actions that undermine peace.",P,0,0,1),
(12,True,"we will deepen partnerships across the continent",P,0,0,1),
(12,True,"We will advance trade and investment in sectors of shared interest",P,0,0,1),
(12,True,"Canada will strengthen engagement with key continental institutions",P,0,0,1),
(12,True,"Canada will build on its extensive network of free trade agreements and work with partners across the hemisphere",P,0,0,1),
(12,True,"Canada will scale up efforts to address transnational challenges like organised crime and irregular migration",P,0,0,1),
(12,True,"Canada will expand trusted partnerships, including with Mexico",P,0,0,1),
(12,True,"We will continue to build our deep historical ties with the Caribbean",P,0,0,1),
(12,True,"We will also work through the Organization of American States",P,0,0,1),
(12,True,"Canada will pursue greater diversification to safeguard our national interests.",P,0,0,0),
(12,True,"We will continue to demonstrate that Canada is a reliable partner",P,0,0,1),
(13,True,"Where Canadian and U.S. interests align, we will develop joint initiatives in the Western Hemisphere",imp(at('usInterestsAlign'),at('jointInitiativesWithUS')),0,0,1),
(13,True,"Where our interests diverge, Canada will resolutely advance Canadian priorities and values.",imp(at('usInterestsDiverge'),at('advancesCanadianPriorities')),0,0,1),
(13,True,"Canada will strengthen relationships with key U.S. counterparts",P,0,0,1),
(13,True,"Canada will also advance transatlantic security and continental defence by investing in Arctic security and defence infrastructure",P,0,0,0),
(13,False,"our ambition to catalyse $1 trillion in investment over the next five years",P,1,1,0),
(13,False,"double non-U.S. goods and services exports to $600 billion annually by 2035",P,1,1,0),
(13,True,"Together, they will support Canadian firms pursuing high-impact transactions",P,0,0,0),
(14,True,"Canada will also work through multilateral and plurilateral initiatives",P,0,0,0),
(14,True,"Canada will work with trusted partners to build a more just, stable, and prosperous order.",P,0,0,0),
(14,True,"We will continue to stand up for cooperative international action by prioritising institutions that are effective platforms",P,0,0,0),
(14,True,"Canada will rally support and leverage its expertise to ensure AI is developed responsibly",P,0,0,0),
(14,True,"Our approach to multilateralism will remain grounded in our values.",P,0,0,0),
(14,True,"We will work to uphold international law, human rights and fundamental freedoms",P,0,0,0),
(14,True,"We will engage constructively with countries that do not share all our values",P,0,0,0),
(15,True,"Canada will work with partners to develop collective economic security mechanisms.",P,0,0,0),
(15,True,"Canada will pursue similar arrangements with countries that face shared vulnerabilities or bring complementary strengths",P,0,0,0),
(15,True,"Canada will join with partners to accelerate global emissions reductions, mobilise climate finance",P,0,0,0),
(15,True,"Canada will translate global climate commitments into tangible results.",P,0,0,0),
(15,True,"Canada will expand a growing network of purpose-built partnerships",P,0,0,0),
(15,True,"Canada will continue to work on specific agendas within existing institutions",P,0,0,1),
(15,True,"we will strengthen the defence and security capabilities needed to protect the Canadian territory",P,0,0,0),
(15,True,"Foreign policy will help build the partnerships and international arrangements",P,0,0,0),
(15,True,"Canada will deepen cooperation with allies and trusted partners across defence production, intelligence, cyber, space",P,0,0,0),
(15,True,"we will increase our reach and support practical cooperation on urgent priorities",P,0,0,1),
(16,True,"Canada will work with the United States, through NORAD and beyond, to strengthen continental defence",P,0,0,1),
(16,True,"Canada will work with its Arctic allies, alongside Indigenous partners and Northerners",P,0,0,1),
(16,True,"Canada will help promote hemispheric security by disrupting illegal drug trafficking and transnational organised crime",P,0,0,0),
(16,True,"Canada will work with partners to advance peace, resilience, and security in the Indo-Pacific region",P,0,0,1),
(16,True,"Canada will also help secure the strategic crescent that links the Canadian Arctic to the Baltic Sea.",P,0,0,1),
(16,False,"putting the country on a path to meeting NATO's 5% pledge by 2035",P,1,1,1),
(17,True,"Canada will continue to stand with Ukraine, now and in the future.",P,0,0,1),
(17,False,"our resources are finite and that they cannot be spread thinly across every issue",neg(at('spreadsThin')),0,0,0),
(18,True,"Canada will continue to direct its international assistance toward poverty reduction",P,0,0,0),
(18,True,"we will explicitly support women and girls",P,0,0,0),
(18,True,"Canada will remain a partner of choice in crises",P,0,0,0),
(18,True,"Canada will work with partners to build solutions to common problems",P,0,0,0),
(18,True,"Canada will focus on areas in which it has proven leadership, expertise, and comparative advantage",P,0,0,0),
(18,True,"Canada will continue to provide life-saving humanitarian assistance, uphold international humanitarian law",P,0,0,0),
(18,True,"Where we see mutual interests with other middle or emerging powers, we will find ways to invest together",imp(at('mutualInterestWithMiddlePowers'),at('investsTogether')),0,0,0),
(18,True,"We will continue to engage Canadians at home and those working and living abroad",P,0,0,0),
(19,True,"Existing frameworks, including Canada's Indo-Pacific Strategy, Arctic Foreign Policy, and Africa Strategy, will be implemented in line with the agenda",P,0,0,0),
(19,True,"will oversee the implementation of this policy",P,0,0,0),
(19,True,"Global Affairs Canada will lead in connecting domestic interests to opportunities abroad",P,0,0,0),
(19,True,"will lead the capabilities within their mandates",P,0,0,0),
]
assert all(E[i][0] <= E[i+1][0] for i in range(len(E)-1))
def res(f, i):
    if f is None: return ('atom', i)
    if f[0]=='atom': return ('atom', A[f[1]] if isinstance(f[1],str) else f[1])
    return (f[0],)+tuple(res(x,i) for x in f[1:])
def lean(f, raw, i):
    if raw is None: return f"Formula.atom {i}"
    if raw[0]=='atom': return f"Formula.atom Atom.{raw[1]}"
    return "Formula."+raw[0]+" "+" ".join("("+lean(None, x, i)+")" for x in raw[1:])
def ev(v,f):
    k=f[0]
    if k=='atom': return v(f[1])
    if k=='neg': return not ev(v,f[1])
    if k=='conj': return ev(v,f[1]) and ev(v,f[2])
    return (not ev(v,f[1])) or ev(v,f[2])
def positive(f):
    k=f[0]
    if k=='atom': return True
    if k=='conj': return positive(f[1]) and positive(f[2])
    return False
def has(kind,f):
    if f[0]==kind: return True
    return any(has(kind,x) for x in f[1:] if isinstance(x,tuple))
def occ(want,f,cur):
    k=f[0]
    if k=='atom': return [f[1]] if want==cur else []
    if k=='neg': return occ(want,f[1],not cur)
    if k=='conj': return occ(want,f[1],cur)+occ(want,f[2],cur)
    return occ(want,f[1],not cur)+occ(want,f[2],cur)
F=[res(e[3],i+1) for i,e in enumerate(E)]
bad={901,902,903,904,905}
intended=lambda n: n not in bad
N=len(E)
st=dict(N=N, will=sum(e[1] for e in E), positive=sum(positive(f) for f in F),
        neg=sum(has('neg',f) for f in F), imp=sum(has('imp',f) for f in F),
        num=sum(e[4] for e in E), date=sum(e[5] for e in E), cp=sum(e[6] for e in E))
assert all(ev(intended,f) for f in F)
alltrue=sum(ev(lambda n: True,f) for f in F)
pos=sum((occ(True,f,True) for f in F),[]); ng=sum((occ(False,f,True) for f in F),[])
mixed=[n for n in pos if n in ng]
assert mixed and all(n==913 for n in mixed), mixed
st['alltrue']=alltrue; st['nonpos']=N-st['positive']
print(st, 'mixed', mixed)
nonpos=[(i+1,E[i][0],E[i][2]) for i,f in enumerate(F) if not positive(f)]
for x in nonpos: print(x)
out=[]
out.append('''/-!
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
''')
for k,v in A.items(): out.append(f"def {k} : Nat := {v}")
out.append('''end Atom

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

def catalogue : List Entry := [''')
b=lambda x: 'true' if x else 'false'
rows=[]
for i,e in enumerate(E):
    q=e[2].replace('\\','\\\\').replace('"','\\"')
    rows.append(f'  {{ num := {i+1}, page := {e[0]}, will := {b(e[1])},\n    quote := "{q}",\n    form := {lean(None,e[3],i+1)},\n    hasNumber := {b(e[4])}, hasDate := {b(e[5])}, namesCounterpart := {b(e[6])} }}')
out.append(",\n".join(rows))
out.append(''']

def countIf (p : Entry → Bool) : List Entry → Nat
  | [] => 0
  | e :: es => (if p e then 1 else 0) + countIf p es

def collect (f : Formula → List Nat) : List Entry → List Nat
  | [] => []
  | e :: es => f e.form ++ collect f es

/-! ## Counts (computed by Lean from the catalogue) -/
''')
def th(name,doc,expr,val):
    out.append(f"/-- {doc} -/\ntheorem {name} : {expr} = {val} := by decide +kernel\n")
th('catalogue_size','Number of entries.','catalogue.length',N)
th('count_will','Entries that use "will" as a commitment.','countIf (fun e => e.will) catalogue',st['will'])
th('count_positive','Entries with no negation and no conditional.','countIf (fun e => e.form.positive) catalogue',st['positive'])
th('count_conditional','Entries containing a conditional.','countIf (fun e => e.form.hasImp) catalogue',st['imp'])
th('count_negative','Entries containing a negation.','countIf (fun e => e.form.hasNeg) catalogue',st['neg'])
th('count_with_number','Entries that state a number.','countIf (fun e => e.hasNumber) catalogue',st['num'])
th('count_with_date','Entries that state a date or deadline.','countIf (fun e => e.hasDate) catalogue',st['date'])
th('count_naming_counterpart','Entries that name a specific country, region or institution.','countIf (fun e => e.namesCounterpart) catalogue',st['cp'])
out.append('''/-! ## Consistency of the whole catalogue -/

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
''')
open(os.path.join(os.path.dirname(os.path.abspath(__file__)),'..','NorthStar','Catalogue.lean'),'w',encoding='utf-8').write("\n".join(out))
