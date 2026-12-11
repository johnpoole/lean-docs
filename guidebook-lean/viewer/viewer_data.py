# Viewer data for this project. Used by tools/build_viewer.py at the repo root.
import json, os, sys, io, contextlib
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
with contextlib.redirect_stdout(io.StringIO()):
    import gb_lean as G
ENT, ST, IST = G.ENT, G.ST, G.IST
secs = []
for e in ENT:
    if e['sec'] not in secs: secs.append(e['sec'])
entries = [dict(n=i+1, g=secs.index(e['sec']), ref=f"{e['sec']} {e['letter']}", page=e['page'],
                where=f"{e['title']}, page {e['page']}", quote=e['quote'], form=e['form'],
                flags=dict(will=e['will'], may='may' in e['mods'], encourage='encourage' in e['mods'] or 'discourage' in e['mods'],
                           consider='consider' in e['mods'], noword=not e['mods']))
           for i, e in enumerate(ENT)]
def data(BUILT):
  return dict(
 meta=dict(title="Guidebook for Great Communities in Lean",
   subtitle="A Lean 4 formalization of The Guidebook for Great Communities (City of Calgary, proposed March 2020)",
   pills=["243 policies read from the PDF", "Every quote checked against the PDF text"],
   caveat="Lean checks the logic of this formalization. It does not check that the formalization captures the document. Recording which directive words each policy uses, and pairing introductions with policies, was done by hand."),
 tiles=[dict(value=str(ST['N']), label="lettered policies, 2.1 a to 4.4 o"),
        dict(value=str(ST['strict']), label="use shall, must or require: apply without exception"),
        dict(value=str(ST['shouldOnlyClass']), label="use should: apply unless shown not reasonable"),
        dict(value=str(ST['undefinedStrictReading']), label="use neither: the Guidebook defines no force for them")],
 strip=dict(title="Every lettered policy, by section",
   note="One mark per lettered policy, stacked on its policy section. Grey marks use should. Select a mark to read it.",
   tableLabel="Show all policies as a table", axisLabel="Policy section", groups=secs, rotate=True, minStep=17,
   ring=dict(flag="will", label="Uses will")),
 forms=[dict(key="mandatory", label="Without exception (shall, must, require)", color="neg", symbol="square"),
        dict(key="should", label="Should", color="plain", symbol="circle"),
        dict(key="other", label="No defined force", color="cond", symbol="diamond")],
 filters=[dict(label="All"), dict(label="Without exception", form="mandatory"), dict(label="Should", form="should"),
          dict(label="No defined force", form="other"), dict(label="Uses will", flag="will"),
          dict(label="Uses may", flag="may"), dict(label="Encouraged or discouraged", flag="encourage"),
          dict(label="Consider or explore", flag="consider")],
 flagLabels=[dict(key="will", label="Uses will", short="Will"), dict(key="may", label="Uses may", short="May"),
             dict(key="encourage", label="Encouraged or discouraged", short="Encourage"),
             dict(key="consider", label="Consider or explore", short="Consider"),
             dict(key="noword", label="No directive word", short="No word")],
 entries=entries,
 defaultEntry=next(i+1 for i, e in enumerate(ENT) if e['sec']=='2.14' and e['letter']=='d'),
 notes=dict(proved="Each line is a theorem in the project. Dashed chips mark a result that depends on a reading or on a non-statutory part of the document. Select a line to see what it rests on in the diagram below.",
            deps="Left: what the result rests on. Right: results. A dashed box is something other than the statutory text read plainly.",
            axiomsPending="Lean axioms: pending build"),
 parts=[dict(id=1, title="Part 1: the catalogue", note="Every lettered policy in order, sorted by the force the Guidebook itself gives its words in policy 4.4."),
        dict(id=2, title="Part 2: mechanical checks", note="Generic checks run across the whole document. Which kinds of check to run was the formalizer's choice.")],
 inputs=[dict(id="doc", kind="document", short="the document", label="The Guidebook's statutory text and figures"),
         dict(id="R1", kind="reading", short="R1", label="R1: read policy 4.4 n literally",
              text="Policy 4.4 n lists will beside shall, must and require as words that apply without exception. Most uses of will in the policies read as description, for example areas that will have the following characteristics. R1 takes 4.4 n at its word."),
         dict(id="APP", kind="nonstatutory", short="Appendix 1", label="Appendix 1 worked examples",
              text="Policy 4.4 c says the appendices are supporting information and not part of the statutory document. Results that rest on Appendix 1 show whether its examples follow the rules. They bind nothing.")],
 results=[
  dict(id="r1", part=1, name="catalogue_size", short=f"{ST['N']} lettered policies in {ST['sections']} sections", text=f"The Guidebook has {ST['N']} lettered policies in {ST['sections']} policy sections: {ST['ch2']} in Chapter 2, {ST['ch3']} in Chapter 3 and {ST['ch4']} in Chapter 4.", uses=["doc"]),
  dict(id="r2", part=1, name="count_strict", short=f"{ST['strict']} apply without exception", text=f"{ST['strict']} of {ST['N']} policies use shall, must or require, the words policy 4.4 n says apply without exception.", uses=["doc"]),
  dict(id="r3", part=1, name="count_should_not_strict", short=f"{ST['shouldOnlyClass']} are should policies", text=f"{ST['shouldOnlyClass']} use should and no stronger word. Under policy 4.4 m they apply unless shown not reasonable, practical or feasible.", uses=["doc"]),
  dict(id="r4", part=1, name="count_no_defined_force_strict_reading", short=f"{ST['undefinedStrictReading']} have no defined force", text=f"{ST['undefinedStrictReading']} use neither. They rely on may, encouraged, consider, explore or a bare instruction, and policy 4.4 gives no rule for any of those.", uses=["doc"]),
  dict(id="r5", part=1, name="count_literal_mandatory", short=f"Counting will raises {ST['strict']} to {ST['literal']}", text=f"{ST['will']} policies use will. If 4.4 n is read literally, the number that apply without exception rises from {ST['strict']} to {ST['literal']}.", uses=["doc", "R1"]),
  dict(id="r6", part=2, name="dangling_count", short="Two cross-references point nowhere", text="Two cross-references cite policies that do not exist: policies 2.32 on page 58 and policies 2.31 on page 78. Chapter 2 ends at 2.30. The other 37 references resolve.", uses=["doc"]),
  dict(id="r7", part=2, name="intent_stronger_than_policy", short=f"{IST['weaker']} introductions say must where the policy says should", text=f"In {IST['weaker']} places the introduction says must or require and the policy on the same subject says should. Policy 4.4 l makes the policy prevail, so those requirements are not mandatory. One more requirement in an introduction has no policy at all.", uses=["doc"]),
  dict(id="r8", part=2, name="readings_2_27_differ", short="Policy 2.27 a has two readings", text="Policy 2.27 a, on approving buildings above their scale limit, mixes or and and in one list. Its two readings give different answers for a building with site constraints and nothing else.", uses=["doc"]),
  dict(id="r9", part=2, name="applicability_sources_agree", short="Modifier applicability agrees in three places", text="The category pages, the modifier pages and Figure 30 all agree on which policy modifier applies to which category.", uses=["doc"]),
  dict(id="r10", part=2, name="one_wording_mismatch", short="2.17 a wording is wider than the lists", text="Policy 2.17 a says Commercial Flex modifies Neighbourhood Commercial categories, which takes in Commercial Local. The lists and Figure 30 limit it to Major and Minor.", uses=["doc"]),
  dict(id="r11", part=2, name="no_gap_in_scales", short="Storey limits are consistent", text="The five scale modifiers leave no gap from 1 to 100 storeys, High and Tall meet at 26 and 27 without overlap, and each figure is stated the same way in the figure, the introduction and the policy.", uses=["doc"]),
  dict(id="r12", part=2, name="zones_add_up", short="Transit distances add up", text="The 300 metre core zone plus the 300 metre transition zone equals the 600 metres policy 4.3 uses.", uses=["doc"]),
  dict(id="r13", part=2, name="vehicle_oriented_at_high_activity", short="Two Appendix examples depart from the rules", text="Of the eight worked examples in Appendix 1, one puts the Vehicle-Oriented modifier at a high activity level, where policy 2.20 b says lower activity, and one names a category, Industrial Core General, that is not among the fourteen.", uses=["doc", "APP"]),
 ],

 footnotes=[
  "Where the data comes from: the policy list is the table in viewer/table.py, which also generates Guidebook/Catalogue.lean. A script checked that every quote appears in the PDF text. The plain-language wording of each result was written by hand.",
  "The proved status and axiom lists come from the lake build log for this project, saved in viewer/axioms.json.",
  "To reuse this page for another Lean project, replace the JSON block marked TEMPLATE DATA."],
 plain=dict(
  title="The Guidebook for Great Communities: what a line-by-line check found",
  lead=f"The Guidebook for Great Communities is a planning document the City of Calgary proposed in March 2020. This page reports a mechanical check of it: every one of its {ST['N']} lettered policies (called rules on this page) was pulled out, sorted by how firm it is, and tested for places where the document disagrees with itself.",
  statusOk="All the checks below were run by computer and passed.",
  statusWait="The computer checks have not been run yet. Treat everything below as provisional.",
  short=[
   f"Very little of the Guidebook is a firm requirement. {ST['strict']} of {ST['N']} rules use “shall”, “must” or “require”. {ST['shouldOnlyClass']} say “should”, which the Guidebook says can be set aside where a rule is not reasonable, practical or feasible.",
   f"{ST['undefinedStrictReading']} rules use wording such as “may”, “encouraged” or “consider”. The Guidebook does not say how firm those are.",
   "The check found a few loose ends: two references to rules that do not exist, introductions that sound firmer than the rules under them, and one rule that can be read two ways.",
   "This is a check of wording and numbers. It says nothing about whether the Guidebook is a good one."],
  kindsTitle="How firm are the rules?",
  kindsNote="The Guidebook says what its own words mean in policy 4.4. Every rule was sorted by the strongest of those words it uses.",
  kinds=[dict(form="mandatory", label="say “shall”, “must” or “require”", explain="Required. The Guidebook says these apply in every situation, without exception."),
         dict(form="should", label="say “should”", explain="Expected. These apply unless it is clearly shown that the rule is not reasonable, practical or feasible."),
         dict(form="other", label="use neither", explain="They say “may”, “encouraged”, “consider” or give a bare instruction. The Guidebook does not say how firm these are.")],
  issuesNote="None of these is a contradiction between two rules. They are places where the document is inconsistent or unclear.",
  findings=[
   dict(title="Two references point to rules that do not exist",
        text="The text cites “policies 2.32” and “policies 2.31”. Chapter 2 ends at 2.30. The other 37 references to rule numbers lead to real rules.",
        where="Pages 58 and 78"),
   dict(title="Introductions sound firmer than the rules under them",
        text=f"In {IST['weaker']} places an introduction says something “must” happen or is “required”, and the rule on the same subject says “should”. The Guidebook says the rule wins, so those requirements are not firm. One more requirement in an introduction has no rule at all."),
   dict(title="The word “will” could change the count",
        text=f"The Guidebook lists “will” beside “shall” and “must” as a word with no exceptions. {ST['will']} rules use “will”, mostly to describe an area and not to give an order. Taken literally, the number of firm rules rises from {ST['strict']} to {ST['literal']}.",
        where="Policy 4.4 n"),
   dict(title="One rule can be read two ways",
        text="The rule on approving buildings taller than their height limit strings its conditions together with both “or” and “and”. The two ways of reading it give different answers for a building that has site constraints and nothing else.",
        where="Policy 2.27 a"),
   dict(title="One rule is worded more widely than the lists beside it",
        text="A rule says the Commercial Flex label applies to Neighbourhood Commercial areas, which would take in the Local kind. The lists and the summary chart limit it to Major and Minor.",
        where="Policy 2.17 a and Figure 30"),
   dict(title="Two worked examples do not follow the rules",
        text="Of eight examples in Appendix 1, one puts a vehicle-oriented label on a high-activity area, where the rule says lower activity, and one names a category that is not among the fourteen. The appendix is not a binding part of the document.",
        where="Appendix 1"),
   dict(ok=True, title="The chart of which label applies where agrees with the text",
        text="The category pages, the label pages and the summary chart all agree on which labels can be attached to which kinds of area."),
   dict(ok=True, title="Height limits are consistent",
        text="The five height bands leave no gap between 1 and 100 storeys, the top two meet at 26 and 27 without overlapping, and each figure is the same wherever it appears."),
   dict(ok=True, title="Transit distances add up",
        text="The 300 metre inner zone and the 300 metre outer zone add up to the 600 metres used elsewhere.")],
  limits=[
   "It checks wording and numbers, not meaning. Two rules can pull against each other in practice without using words a computer would flag.",
   "Most rules say “should” or something looser. Loosely worded rules rarely contradict each other on paper, so finding no contradiction is weak evidence that the document is coherent.",
   "The checking program (Lean) confirms the counting and comparing were done correctly. It cannot confirm that each rule was read off the page correctly. Which words each rule uses, and which introduction goes with which rule, were recorded by hand.",
   "Which kinds of check to run was chosen by the AI that did this work, not by the City and not by the person who asked for it."],
  lookupTitle="Look up a rule",
  lookupNote="Type a word or a rule number to see a short quote from matching rules and how firm each one is.",
  lookupPlaceholder="For example: parking, heritage, 2.14"))

TITLE = 'Guidebook Lean results'
SEARCH = "An interactive viewer for a Lean 4 formalization of Calgary's Guidebook for Great Communities. It shows every lettered policy as a mark by policy section, sorted by whether it applies without exception, and lists the consistency checks Lean ran. A proof-results dashboard with a dot strip, a dependency diagram and a table view."
