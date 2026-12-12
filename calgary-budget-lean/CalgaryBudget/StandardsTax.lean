import CalgaryBudget.Standards

/-!
# Debt against revenue, and tax increases against population growth and inflation (targeted)

Written by hand. Figures typed from the budget:
* page 52: total outstanding debt; page 5: total revenue (both in `Standards`).
* page 51: combined population growth and CPI inflation, and combined
  population growth and Municipal Price Index inflation, 2027 to 2030.
* page 56: total property tax revenue 2026 to 2030, and the total property
  tax increase on existing properties 2027 to 2030.
Percentages are in tenths of a per cent (15.0% is 150).
-/

namespace CalgaryBudget.StandardsTax
open CalgaryBudget.Standards

def taxIncrease : List Nat := [150, 100, 77, 60]
def popCpi : List Nat := [37, 37, 35, 36]
def popMpi : List Nat := [47, 47, 44, 41]
def taxRevenue : List Nat := [2520, 2943, 3282, 3581, 3845]

/-- Debt as a per cent of the same year's budgeted revenue, rounded. -/
theorem debt_to_revenue :
    planYears.map (fun y => (200 * y.debt + y.revenue) / (2 * y.revenue)) = [72, 91, 110, 128] := by decide +kernel

/-- From 2027 to 2030 debt grows to 2.351 times, revenue to 1.319 times (truncated). -/
theorem debt_grows_faster_than_revenue :
    1000 * y2030.debt / y2027.debt = 2351 ∧ 1000 * y2030.revenue / y2027.revenue = 1319 := by decide +kernel

/-- Each year's tax increase less population growth plus CPI inflation. -/
theorem tax_increase_above_population_and_cpi :
    List.zipWith (· - ·) taxIncrease popCpi = [113, 63, 42, 24] ∧
    (List.zipWith (fun t p => decide (p < t)) taxIncrease popCpi).all id = true := by decide +kernel

/-- Each year's tax increase less population growth plus MPI inflation. -/
theorem tax_increase_above_population_and_mpi :
    List.zipWith (· - ·) taxIncrease popMpi = [103, 53, 33, 19] ∧
    (List.zipWith (fun t p => decide (p < t)) taxIncrease popMpi).all id = true := by decide +kernel

def compound (l : List Nat) : Nat := l.foldl (fun acc t => acc * (1000 + t)) 1

/-- Four years compounded: tax 44.4%, population plus CPI 15.3%, population plus MPI 19.1%. -/
theorem compounded_2027_to_2030 :
    compound taxIncrease = 1444149300000 ∧ compound popCpi = 1153075163940 ∧ compound popMpi = 1191364326036 := by decide +kernel

/-- Yearly growth in total property tax revenue, 2027 to 2030, rounded to a tenth of a per cent. -/
theorem tax_revenue_growth :
    List.zipWith (fun a b => (2000 * (b - a) + a) / (2 * a)) taxRevenue taxRevenue.tail = [168, 115, 91, 74] := by decide +kernel

/-- Every year's increase is above a 2.5% levy limit. -/
theorem every_increase_above_two_and_a_half :
    taxIncrease.all (fun t => decide (25 < t)) = true := by decide +kernel

end CalgaryBudget.StandardsTax
