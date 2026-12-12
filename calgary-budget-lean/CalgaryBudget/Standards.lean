/-!
# The budget against standards from outside it (targeted)

Written by hand. This file is not part of the neutral pass. It tests the
budget against four standards that come from outside the document:

1. Council's own policies: the Debt Policy (CP2020-05) and the Fiscal
   Stability Reserve policy (CFO002).
2. Alberta's Municipal Government Act (MGA), sections 243, 283.1 and 358.1.
3. The City's own record of budget against actual, 2023 to 2025. That part
   is generated into `StandardsTrack.lean`, with the tolerance left open.
4. From outside Alberta: the Government Finance Officers Association of the
   United States and Canada (GFOA), "Achieving a Structurally Balanced
   Budget" (2012) and "Fund Balance Guidelines for the General Fund" (2015).

The source texts are in `standards/sources/`. Each threshold below is copied
from a source and named. Where a source can be read two ways, both readings
are encoded and named. Nothing here says the budget is good or bad: each
result says only whether the printed figures meet a stated threshold, under a
stated reading.

Budget figures are typed from the pages cited, in $ millions unless a comment
says otherwise. Lean checks the arithmetic. It does not check that a figure was
typed correctly, that a reading is the right one, or that a source is the
right standard to use.
-/

namespace CalgaryBudget.Standards

/-- One year of the budget. All in $ millions except `fsrPct`.
* `revenue`, `otherRevenue`, `ongoing`, `netOfReserve`, `netReserve`:
  page 5, operating budget table ("Total revenue", "All other revenue",
  "Ongoing", "Total expenditures net of reserve activity",
  "Net reserve activity").
* `debt`: page 52, "Total outstanding debt ($ millions)". The table notes it
  excludes the debenture attributable to ENMAX.
* `fsrPct`: page 52, "FSR uncommitted balance as per cent of operating
  spending", in hundredths of a per cent (6.93% is 693). -/
structure Year where
  year : Nat
  revenue : Nat
  otherRevenue : Nat
  ongoing : Nat
  netOfReserve : Nat
  netReserve : Nat
  debt : Nat
  fsrPct : Nat

def y2026 : Year := ⟨2026, 5118, 648, 4512, 4833, 285, 3792, 693⟩
def y2027 : Year := ⟨2027, 5963, 824, 5179, 5434, 529, 4268, 620⟩
def y2028 : Year := ⟨2028, 6573, 870, 5688, 5904, 669, 6010, 577⟩
def y2029 : Year := ⟨2029, 7203, 932, 6204, 6256, 947, 7927, 551⟩
def y2030 : Year := ⟨2030, 7867, 1002, 6704, 6746, 1121, 10038, 519⟩

/-- The four years the budget is for. -/
def planYears : List Year := [y2027, y2028, y2029, y2030]
/-- The same, with 2026 (the approved year the tables start from). -/
def allYears : List Year := y2026 :: planYears

/-! ## Standard 2: the Municipal Government Act -/

/-- MGA 243(3): "The estimated revenue and transfers under subsection (2) must
be at least sufficient to pay the estimated expenditures and transfers under
subsection (1)." On page 5, reserve withdrawals are netted into "Net reserve
activity", which is a net transfer to reserves, so the test is
revenue ≥ expenditures net of reserve activity + net reserve activity. -/
def meetsMga243 (y : Year) : Bool := decide (y.netOfReserve + y.netReserve ≤ y.revenue)

/-- Reading A of section 242: each year's figures are an operating budget, so
243(3) applies to every year. It holds in all four years, and in 2026. -/
theorem mga_243_3_every_year : allYears.all meetsMga243 = true := by decide +kernel

/-- Reading B: only 2027 is an operating budget under section 242 (adopted by
January 1 of its own year); 2028 to 2030 are a financial plan under section
283.1, which sets no balance rule. It holds for 2027. -/
theorem mga_243_3_2027_only : meetsMga243 y2027 = true := by decide +kernel

/-- The test is met with nothing to spare: in every year revenue equals
expenditures plus net transfers to reserves exactly, which is what the
budget's "Net operating budget" line of zero says. -/
theorem mga_243_3_exactly_balanced :
    allYears.all (fun y => decide (y.netOfReserve + y.netReserve = y.revenue)) = true := by
  decide +kernel

/-- MGA 283.1(2) and (4): a financial plan for "at least the next 3 financial
years", not counting the year it is prepared in. The budget was prepared in
2026 (report C2026-0802) and its operating tables run 2027 to 2030. -/
theorem mga_283_1_operating_years :
    (planYears.map Year.year).length = 4 ∧ 3 ≤ (planYears.map Year.year).length ∧
      (planYears.map Year.year).all (fun y => decide (2026 < y)) = true := by
  decide +kernel

/-- MGA 283.1(3) and (4): a capital plan for "at least the next 5 financial
years". Page 5's capital table has columns 2027, 2028, 2029, 2030 and
"2031+". Reading A: "2031+" covers at least 2031, so five years are covered.
Reading B: only columns for a single year count, so four are. Whether this
document is the capital plan the section requires is not known. -/
theorem mga_283_1_capital_years :
    5 ≤ ([2027, 2028, 2029, 2030, 2031] : List Nat).length ∧
      ¬ 5 ≤ ([2027, 2028, 2029, 2030] : List Nat).length := by
  decide

/-- MGA 358.1(2): no municipality other than a non-conforming one may have a
tax ratio above 5:1. Pages 56 and 57 give the 2027 expected ratio as 4.35:1
(and 4.63:1 for 2026). In hundredths. No ratio is printed for 2028 to 2030.
Premise: Calgary is not a "non-conforming municipality" (a ratio above 5:1 in
its May 31, 2016 bylaw); the budget's glossary says the 5:1 ceiling applies
to it, and the 2016 bylaw was not read. -/
theorem mga_358_1_tax_ratio_2027 : (435 : Nat) ≤ 500 ∧ (463 : Nat) ≤ 500 := by decide

/-! ## Standard 1: Council's own policies -/

/-- Debt Policy 6.2.1: "Total Debt shall not exceed 1.6 times Revenue."
In whole numbers: 10 × debt ≤ 16 × revenue. -/
def withinDebtLimit (debt revenue : Nat) : Bool := decide (10 * debt ≤ 16 * revenue)

/-- Reading A: Revenue is the same year's budgeted total revenue (page 5).
Every year 2027 to 2030 is within the limit. -/
theorem debt_limit_reading_same_year_revenue :
    planYears.all (fun y => withinDebtLimit y.debt y.revenue) = true := by decide +kernel

/-- Under reading A, the share of the limit used, in whole per cent rounded to
the nearest, is 45, 57, 69 and 80 for 2027 to 2030: exactly the figures page
52's chart prints. So the chart measures debt against the same year's budgeted
total revenue (page 5), which includes government operating grants (page 5,
Note 3) and is not the audited figure the policy defines (reading B below). -/
theorem debt_limit_share_reading_same_year :
    planYears.map (fun y => (2000 * y.debt + 16 * y.revenue) / (32 * y.revenue)) =
      [45, 57, 69, 80] := by
  decide +kernel

/-- For 2026 the same reading gives 46.3 per cent, but page 52's chart prints
43. So the chart's 2026 bar is not on the same basis, or uses other figures.
In tenths of a per cent. -/
theorem debt_limit_2026_chart_not_reproduced :
    10000 * y2026.debt / (16 * y2026.revenue) = 463 ∧ (463 : Nat) ≠ 430 := by decide +kernel

/-- Reading B: the policy's own definition (3.1.11): "The total revenue
reported in the City's last available audited annual financial statement, net
of any transfers from other levels of government reported as revenue, and net
of contributed or donated tangible capital assets reported as revenue", with
ENMAX excluded. For a given year's debt the relevant Revenue is the latest
audited one at that time, which for 2030 does not exist yet. For the 2030 debt
of $10,038 million, the limit holds exactly when that Revenue is at least
$6,274 million. -/
theorem debt_limit_2030_needs_revenue (r : Nat) :
    withinDebtLimit y2030.debt r = true ↔ 6274 ≤ r := by
  unfold withinDebtLimit
  simp only [decide_eq_true_eq]
  show 10 * 10038 ≤ 16 * r ↔ 6274 ≤ r
  omega

/-- The same threshold for 2029 ($7,927 million of debt): $4,955 million. -/
theorem debt_limit_2029_needs_revenue (r : Nat) :
    withinDebtLimit y2029.debt r = true ↔ 4955 ≤ r := by
  unfold withinDebtLimit
  simp only [decide_eq_true_eq]
  show 10 * 7927 ≤ 16 * r ↔ 4955 ≤ r
  omega

/-- One audited year, from the Consolidated Statement of Operations (2025
page 41, 2024 page 43, 2023 page 43), in thousands. ENMAX can be a loss, so
these are integers. See standards/sources/calgary-debt-limit-notes.txt. -/
structure Audited where
  totalRevenues : Int
  operatingTransfers : Int
  enmax : Int
  developerContributions : Int
  printedLimit : Int

def a2023 : Audited := ⟨4606195, 179306, -15608, 188830, 7697013⟩
def a2024 : Audited := ⟨4915027, 178613, 181248, 145368, 7806635⟩
def a2025 : Audited := ⟨5659238, 212595, 507117, 202137, 8566813⟩

/-- Revenue as the City's reports compute it: total revenues plus all other
contributions and transfers, less capital grants, less contributed assets,
less ENMAX. That comes to total revenues plus developer contributions less
ENMAX. Operating grants stay in. -/
def revenueAsReported (a : Audited) : Int := a.totalRevenues + a.developerContributions - a.enmax

/-- Revenue read literally: "net of any transfers from other levels of
government", so operating grants come out as well. -/
def revenueLiteral (a : Audited) : Int := revenueAsReported a - a.operatingTransfers

/-- 1.6 times the reports' Revenue matches the printed debt limit to the
nearest thousand in all three years (16 × revenue is within 5 of 10 × the
printed limit). This is how the City's own audited notes apply 6.2.1. -/
theorem debt_limit_reports_method_reproduced :
    [a2023, a2024, a2025].all (fun a =>
      decide ((16 * revenueAsReported a - 10 * a.printedLimit).natAbs ≤ 5)) = true := by
  decide +kernel

/-- The literal reading does not reproduce any printed limit: it is off by
more than $250 million of limit every year. So the reports take out capital
grants but leave operating grants in, while 3.1.11 says "any transfers". -/
theorem debt_limit_literal_reading_not_reports_method :
    [a2023, a2024, a2025].all (fun a =>
      decide (2500000 < (16 * revenueLiteral a - 10 * a.printedLimit).natAbs)) = true := by
  decide +kernel

/-- Measured against 2025's audited Revenue as the reports compute it
($5,354,258 thousand, a limit of $8,566.8 million), the planned debt is within
the limit in 2027, 2028 and 2029 and over it in 2030. In thousands. -/
theorem debt_limit_against_2025_revenue_reported :
    planYears.map (fun y => decide (10 * (1000 * (y.debt : Int)) ≤ 16 * revenueAsReported a2025)) =
      [true, true, true, false] := by
  decide +kernel

/-- The same against 2025's Revenue read literally ($5,141,663 thousand). -/
theorem debt_limit_against_2025_revenue_literal :
    planYears.map (fun y => decide (10 * (1000 * (y.debt : Int)) ≤ 16 * revenueLiteral a2025)) =
      [true, true, true, false] := by
  decide +kernel

/-- How far 2025's audited Revenue is below the exact 2030 threshold of
$6,273.75 million (10 × 10,038 = 16 × 6,273.75): $919.5 million as the reports
compute it, $1,132.1 million read literally. In thousands. -/
theorem debt_limit_2030_gap_from_2025 :
    6273750 - revenueAsReported a2025 = 919492 ∧ 6273750 - revenueLiteral a2025 = 1132087 := by
  decide +kernel

/-- Fiscal Stability Reserve policy (CFO002), clause C: "The minimum FSR
balance is set at 5% of The City's tax-supported gross operating expenditure
(net of recoveries), excluding the utilities." Clause D: "The target balance
for the reserve is to be 15%" of the same. The policy text does not say whether
committed money counts. Reading A: only the uncommitted balance counts, as page
52 prints it. The 2023 Annual Financial Report (page 28) says Council approved
this in December 2023 (EC2023-1211); that decision itself was not read. The
base is taken as page 52's "operating spending", whose definition the budget
does not give. Every year 2026 to 2030 is at or above the minimum. -/
theorem fsr_minimum_uncommitted_reading :
    allYears.all (fun y => decide (500 ≤ y.fsrPct)) = true := by decide +kernel

/-- Under the same reading, no year reaches the 15 per cent target. -/
theorem fsr_target_uncommitted_reading :
    allYears.all (fun y => decide (y.fsrPct < 1500)) = true := by decide +kernel

/-- The margin above the minimum shrinks every year, to 0.19 points in 2030
(in hundredths of a point). -/
theorem fsr_margin_shrinks :
    allYears.map (fun y => y.fsrPct - 500) = [193, 120, 77, 51, 19] := by decide +kernel

/-- Reading B of the base: the policy measures against "tax-supported gross
operating expenditure (net of recoveries), excluding the utilities", and page
52 does not say what its "operating spending" is. If page 5's ongoing
spending is used instead, the $319.66 million uncommitted balance is below 5
per cent in 2030 (4.77 per cent) and above it in 2029 (5.15 per cent). In
hundredths of a million: 20 × balance < ongoing × 100 means under 5 per cent.
(Page 5's ongoing spending includes utilities, which the policy excludes, so
this reading is not the policy's base either.) -/
theorem fsr_minimum_against_ongoing :
    31966 * 20 < y2030.ongoing * 100 ∧ ¬ (31966 * 20 < y2029.ongoing * 100) := by decide +kernel

/-! ## Standard 4: GFOA, from outside Alberta -/

/-- GFOA, "Achieving a Structurally Balanced Budget": "recurring revenues are
greater than or equal to recurring expenditures in the adopted budget". The
budget splits spending into ongoing and one-time (page 5); ongoing is taken
as recurring. It does not split revenue, so `nonRecurring` is a parameter: the
part of total revenue that is one-time. -/
def structurallyBalanced (y : Year) (nonRecurring : Nat) : Bool :=
  decide (y.ongoing + nonRecurring ≤ y.revenue)

/-- For every year whose ongoing spending is no more than its total revenue,
structural balance holds exactly when one-time revenue is no more than total
revenue minus ongoing spending. (Without that condition the statement is
false: whole-number subtraction stops at zero, so a year that spends more
than it takes in would wrongly pass with no one-time revenue. All five budget
years meet the condition; see `structural_balance_margins`.) -/
theorem structural_balance_threshold (y : Year) (x : Nat) (h : y.ongoing ≤ y.revenue) :
    structurallyBalanced y x = true ↔ x ≤ y.revenue - y.ongoing := by
  simp only [structurallyBalanced, decide_eq_true_eq]; omega

/-- Those margins, 2026 to 2030: $606, 784, 885, 999 and 1,163 million. -/
theorem structural_balance_margins :
    allYears.map (fun y => y.revenue - y.ongoing) = [606, 784, 885, 999, 1163] := by
  decide +kernel

/-- Reading A: every revenue line on page 5 is recurring. Then every year is
structurally balanced. -/
theorem structural_balance_all_recurring :
    allYears.all (fun y => structurallyBalanced y 0) = true := by decide +kernel

/-- Reading B, the strictest the table allows: all of "All other revenue" is
one-time. Its note lists proceeds from sales of tangible capital assets and
developer contributions (which GFOA's examples treat as non-recurring) along
with return on equity, grants and licence fees (which are recurring). Under
this reading 2026 and 2027 fall short, by $42 and $40 million, and 2028 to
2030 are balanced. -/
theorem structural_balance_other_revenue_one_time :
    allYears.map (fun y => structurallyBalanced y y.otherRevenue) = [false, false, true, true, true] ∧
      y2026.ongoing + y2026.otherRevenue - y2026.revenue = 42 ∧
      y2027.ongoing + y2027.otherRevenue - y2027.revenue = 40 := by
  decide +kernel

/-- GFOA, "Fund Balance Guidelines": unrestricted fund balance of "no less than
two months" of regular operating revenues or expenditures, that is one sixth,
16.67 per cent. Premise: the uncommitted Fiscal Stability Reserve stands in
for that balance, and page 52's "operating spending" for the expenditures.
Both are assumptions: GFOA's term comes from US fund accounting, and its note
[5] says a significantly lower level may suit the largest cities. Under the
premise no year reaches two months. -/
theorem gfoa_two_months_not_met :
    allYears.all (fun y => decide (6 * y.fsrPct < 10000)) = true := by decide +kernel

end CalgaryBudget.Standards
