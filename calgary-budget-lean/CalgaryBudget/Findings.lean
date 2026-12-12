/-!
# The places that do not agree, one small theorem each

Written by hand. Each theorem restates one finding with the figures typed in
from the page cited, so it can be read on its own. The same failures show up
in `Relations` and `Ratios`, which were generated from the PDF text. Amounts
are in the units named in each comment so that everything is a whole number.

Lean checks the arithmetic. It does not check that the figures were typed
correctly, or which of two disagreeing figures is the right one.
-/

namespace CalgaryBudget.Findings

/-- Page 64, Corporate Programs: 2026 is 202 and 2027 is 405 ($ millions), and
the "change in 2027" column prints 205. The difference of the printed figures
is 203. -/
theorem corporate_programs_change : (405 : Int) - 202 = 203 ∧ (203 : Int) ≠ 205 := by decide

/-- Rounding cannot explain it. In tenths of a million: whatever the true 2027
figure (404.5 up to 405.5) and the true 2026 figure (201.5 up to 202.5), the
difference is under 204.5, so it cannot round to 205. -/
theorem corporate_programs_change_is_not_rounding (a b : Int)
    (ha : 4045 ≤ a ∧ a < 4055) (hb : 2015 ≤ b ∧ b < 2025) : a - b < 2045 := by omega

/-- Pages 56 and 57. Page 56 gives the 2029 non-residential increase as 7.1 per
cent. Page 57 prints 7.5 per cent for the typical non-residential property,
with tax of $123,999 in 2028 and $133,252 in 2029. Those dollar figures are a
7.46 per cent rise (746 hundredths of a per cent), not 7.1. -/
theorem nonresidential_2029 :
    (133252 - 123999) * 10000 / 123999 = (746 : Int) ∧ (71 : Int) ≠ 75 := by decide

/-- At 7.1 per cent the 2029 figure would be about $132,803, which is $449
less than the $133,252 printed. -/
theorem nonresidential_2029_at_the_page_56_rate :
    (123999 * 1071 + 500) / 1000 = (132803 : Int) ∧ (133252 : Int) - 132803 = 449 := by decide

/-- Page 168, Planning & Development Services, note 1, in tenths of a million.
The note says the ongoing increase is 9.3 and lists six parts: +2.5, +1.9,
+3.4, a 0.2 reduction, 0.0, and a 2.3 decrease. They add to 5.3. -/
theorem planning_note_parts : (25 : Int) + 19 + 34 - 2 + 0 - 23 = 53 ∧ (53 : Int) ≠ 93 := by decide

/-- The same note gives the General Manager's Office a 2.3 decrease. That
office's own note on page 169 gives a decrease of 3.7, made up of +0.3, +1.4
and a 5.3 refinement (which add to a 3.6 decrease). -/
theorem planning_gm_office : (23 : Int) ≠ 37 ∧ (3 : Int) + 14 - 53 = -36 := by decide

/-- Page 11. The text says the vacancy management program reduces ongoing
costs by $22 million. The table on the same page gives 25, and the table's
total of 143 needs the 25. -/
theorem vacancy_management : (22 : Int) ≠ 25 ∧ (39 : Int) + 43 + 28 + 8 + 25 = 143 := by decide

/-- Request 99 (page 31) gives $0.5 million one-time for the Fire Protective
Services Committee. Pages 79 and 83 give $0.2 million. In tenths. -/
theorem fire_committee : (5 : Int) ≠ 2 := by decide

/-- Request 283 (page 39) gives $0.2 million ongoing for the operating cost of
the C-Law software. The Law page's note gives $0.3 million. In tenths. -/
theorem c_law_operating_cost : (2 : Int) ≠ 3 := by decide

/-- Page 188 gives the City Auditor's Office an ongoing increase of $0.3
million. The office's own note on page 191 says $0.2 million, and then lists
parts of 0.1 and 0.2. In tenths. -/
theorem city_auditor : (3 : Int) ≠ 2 ∧ (1 : Int) + 2 = 3 := by decide

/-- Page 253, Appendix B. The capital total is printed as 1,685.01. Every item
is given to one decimal place and they add to 1,685.1. In hundredths. -/
theorem appendix_b_capital_total : (168501 : Int) ≠ 168510 := by decide

/-- Page 196. The Chief Administrator's Office has 54 staff in every year
(page 195), and its staff per 1,000 residents is printed as 0.00. With the
largest population in the table (1,689 thousand, page 51), 54 staff is more
than 0.03 per 1,000, so it cannot round to 0.00. -/
theorem chief_administrators_office_rate : 54 * 1000 > 30 * (1689 : Int) := by decide

/-- Page 250, Appendix A. Capital Planning and Business Services is shown with
no staff in every year, and with 0.01 staff per 1,000 residents in every year.
0.01 per 1,000 would be about 16 staff at the 2026 population. -/
theorem water_utility_staff_rate : (0 : Int) ≠ 1 ∧ 1583 * 1 / 100 = (15 : Int) := by decide

/-- Page 250 again. The total staff per 1,000 is printed as 1.04 for 2026.
The printed total of 1,631 staff over 1,583 thousand residents is 1.03. The
same one-hundredth gap appears in all five years. -/
theorem water_utility_total_rate : (1631 * 100000 / 1583 : Int) = 103032 ∧ (103032 : Int) < 103500 := by decide

/-- Page 56. Residential share of property tax: 1,386 of 2,520 in 2026 is
55.00 per cent, and 1,634 of 2,943 in 2027 is 55.52 per cent. The text names
a shift of 0.25 and a growth effect of 0.5. Added to 55.00 they give 55.75,
not 55.5. In hundredths of a per cent. -/
theorem tax_share : (1386 * 10000 / 2520 : Int) = 5500 ∧ (1634 * 10000 / 2943 : Int) = 5552
    ∧ (5500 : Int) + 25 + 50 = 5575 := by decide

/-- Page 51. The text says combined population growth and inflation "will
continue to slow from 3.7 per cent in 2027 to an anticipated 3.6 per cent in
2030". The table gives 3.7, 3.7, 3.5, 3.6: it rises in the last year. -/
theorem combined_growth_rises_in_2030 : (35 : Int) < 36 := by decide

/-- Page 52. "Net outstanding debt per capita" is $2,395 for 2026. Total
outstanding debt of $3,792 million over 1.583 million people is $2,395, so
the figure labelled net is the total. -/
theorem debt_per_person_uses_total_debt : (3792 * 1000000 / 1583 : Int) = 2395451 := by decide

/-- Page 52. The Fiscal Stability Reserve's uncommitted balance is $319.66
million in every year, given as 6.93 per cent of operating spending in 2026.
That implies spending of about $4,613 million. No printed total matches:
expenditures are 4,833 and tax-supported expenditures are 4,727. -/
theorem reserve_share_base : (31966 * 10000 / 693 : Int) = 461269
    ∧ (31966 * 10000 / 4833 : Int) = 66141 ∧ (31966 * 10000 / 4727 : Int) = 67624 := by decide

/-- Appendix C, Building & Trade Permit fee schedules (pages 346, 349, 353).
The budget says permit fees rise 3.5 per cent in 2029 and again in 2030
(page 59). The safety inspection fee is $7,109 in the 2028 schedule and
$7,616 in the 2029 schedule, a 7.1 per cent rise (71 per mille), and is still
$7,616 in the 2030 schedule. At 3.5 per cent the 2029 fee would be $7,358.
The base permit fee does the same: $142, then $152, then $152. -/
theorem building_permit_2029_and_2030 :
    ((7616 - 7109) * 1000 / 7109 : Int) = 71 ∧ ((7109 * 1035 + 500) / 1000 : Int) = 7358
    ∧ ((7358 * 1035 + 500) / 1000 : Int) = 7616 ∧ ((152 - 142) * 1000 / 142 : Int) = 70 := by decide

/-- Appendix C, Planning Applications (pages 303 and 307). For a special
function or event the 2029 fee is 473 + 305 + 40 = 818 and the 2030 fee is
490 + 305 + 41 = 836. The middle component is unchanged, so the total rises
2.2 per cent (22 per mille), not the stated 3.5. -/
theorem planning_applications_2030 :
    (473 : Int) + 305 + 40 = 818 ∧ (490 : Int) + 305 + 41 = 836 ∧ ((836 - 818) * 1000 / 818 : Int) = 22 := by decide

/-- Appendix C, Land Use Amendment schedules (pages 281 to 290, which are
pictures). The worked example on the 2028 schedule says to enter "$8,704
($2,547 + $6,157)". Those are the 2026 fees. The 2028 fees printed in the
table beside it are $3,222 and $7,789, which add to $11,011. The 2027
schedule's example was updated: $10,010 ($2,929 + $7,081). -/
theorem land_use_example_uses_2026_fees :
    (2547 : Int) + 6157 = 8704 ∧ (2929 : Int) + 7081 = 10010 ∧ (3222 : Int) + 7789 = 11011 := by decide

/-- Page 256. The index to the fee schedules and bylaws gives 18 page numbers.
Each is one less than the page the section starts on. Pairs are (page given,
page found). -/
theorem appendix_c_index_is_one_page_out :
    [(256, 257), (263, 264), (264, 265), (264, 265), (269, 270), (271, 272), (272, 273), (275, 276), (280, 281),
     (319, 320), (270, 271), (359, 360), (362, 363), (371, 372), (375, 376), (387, 388), (392, 393), (395, 396)].all
      (fun p => p.1 + 1 == p.2) = true := by decide

/-- Page 138 says Water Services maintains over 16,900 kilometres of water,
wastewater and stormwater pipes. Page 247 lists 5,393 km of water pipes,
3,902 km of storm pipes and 4,889 km of sewer pipes, which add to 14,184. -/
theorem pipe_lengths : (5393 : Int) + 3902 + 4889 = 14184 ∧ (14184 : Int) < 16900 := by decide

end CalgaryBudget.Findings
