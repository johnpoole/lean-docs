# Viewer data for this project. Used by tools/build_viewer.py at the repo root.
import os, sys, io, contextlib, importlib.util
HERE = os.path.dirname(os.path.abspath(__file__))
spec = importlib.util.spec_from_file_location('gen', os.path.join(HERE, 'gen.py'))
g = importlib.util.module_from_spec(spec)
with contextlib.redirect_stdout(io.StringIO()):
    spec.loader.exec_module(g)
st = g.st
pages = list(range(1, max(e[0] for e in g.E) + 1))
entries = []
for i, (e, f) in enumerate(zip(g.E, g.F)):
    form = 'conditional' if g.has('imp', f) else 'negation' if g.has('neg', f) else 'plain'
    entries.append(dict(n=i+1, g=e[0]-1, ref=f"Entry {i+1}", page=e[0], where=f"page {e[0]}", quote=e[2], form=form,
        flags=dict(measurable=bool(e[4] or e[5]), counterpart=bool(e[6]), notwill=not e[1],
                   alsoneg=bool(form == 'conditional' and g.has('neg', f)))))

TITLE = 'North Star Lean results'
SEARCH = "An interactive viewer for a Lean 4 formalization of Canada's North Star foreign policy document. It shows every catalogued commitment as a mark by page, which results Lean proved, and which results depend on outside assumptions. A proof-results dashboard with a dot strip, a dependency diagram and a table view."

def data(BUILT):
  return dict(
 meta=dict(title="North Star in Lean",
   subtitle="A Lean 4 formalization of North Star: Canada's Foreign Policy (Global Affairs Canada, December 2026)",
   pills=["No project-specific axioms"],
   caveat="Lean checked the logic of this formalization. It did not check that the formalization captures what the prose means. Deciding what counts as a commitment, and how to code each one, was done by hand."),
 tiles=[dict(value=str(st['N']), label="commitments catalogued, in page order"),
        dict(value=str(st['positive']), label="plain promises with no condition or negation"),
        dict(value=str(st['nonpos']), label="conditional or negative, the only ones that could conflict"),
        dict(value=str(st['num']), label="state a number or a deadline")],
 strip=dict(title="Every commitment, by page",
   note="One mark per commitment, stacked on the page where it appears. Grey marks are plain promises. Select a mark to read it.",
   tableLabel="Show all commitments as a table", axisLabel="Page of the document", groups=[str(p) for p in pages],
   rotate=False, minStep=0, ring=dict(flag="measurable", label="States a number or date")),
 forms=[dict(key="plain", label="Plain promise", color="plain", symbol="circle"),
        dict(key="conditional", label="Conditional", color="cond", symbol="diamond"),
        dict(key="negation", label="Negative", color="neg", symbol="square")],
 filters=[dict(label="All"), dict(label="Conditional", form="conditional"), dict(label="Negative", form="negation"),
          dict(label="States a number or date", flag="measurable"), dict(label="Names a counterpart", flag="counterpart")],
 flagLabels=[dict(key="measurable", label="States a number or date", short="Number or date"),
             dict(key="counterpart", label="Names a counterpart", short="Counterpart"),
             dict(key="alsoneg", label="Also contains a negation", short="Also negative"),
             dict(key="notwill", label='Not phrased with "will"', short="No will")],
 entries=entries,
 defaultEntry=61,
 notes=dict(proved="Each line is a theorem in the project. Dashed chips are outside assumptions the result needs. Select a line to see what it rests on in the diagram below.",
            deps="Left: where the premises come from. Right: results. A result linked to a dashed box holds only if that outside assumption is added.",
            axiomsPending="Lean axioms: pending build"),
 parts=[dict(id=1, title="Part 1: neutral pass", note="Every commitment in page order. No question was chosen in advance."),
        dict(id=2, title="Part 2: targeted tests", note="Questions picked in advance from a conversation about the document. Valid, but not a neutral audit.")],
 inputs=[dict(id="doc", kind="document", short="the document", label="The document's own commitments"),
         dict(id="A1", kind="assumption", short="A1", label="A1: labels track relationship depth",
              text="A country the document gives a partnership label has a deeper relationship than one it gives none. The document never says this."),
         dict(id="A2", kind="assumption", short="A2", label="A2: Israel shares at least as much",
              text="Israel shares Canada's values and interests at least as much as a labelled country does. A contested premise from outside the document, included only to show what follows from it."),
         dict(id="A3", kind="assumption", short="A3", label="A3: most important means overly reliant",
              text="Whichever relationship is the most important is one Canada is overly reliant on. Deliberately strong. The document does not define overly reliant.")],
 results=[
  dict(id="r1", part=1, name="catalogue_satisfiable", short="No contradiction among all 100", text="All 100 commitments can be true at the same time, so the document does not contradict itself.", uses=["doc"]),
  dict(id="r2", part=1, name="positive_true", short="Plain promises cannot conflict", text="Plain positive promises can never contradict each other. This holds for any document, which is why 88 of the 100 are safe by construction.", uses=[]),
  dict(id="r3", part=1, name="only_engagement_is_mixed", short="Only one proposition is both promised and conditioned on", text="Exactly one proposition is both promised and used as a condition: Canada remains engaged. Those uses do not conflict.", uses=["doc"]),
  dict(id="r4", part=1, name="count_with_number", short="3 of 100 state a number or deadline", text="Three of the 100 commitments state a number, and the same three state a deadline.", uses=["doc"]),
  dict(id="r5", part=2, name="consistent", short="Relationship commitments are consistent", text="The fourteen relationship commitments, modelled in more detail, can all hold at once.", uses=["doc"]),
  dict(id="r6", part=2, name="israel_depth_undetermined", short="Israel's place is undetermined", text="The text does not fix whether the relationship with Israel is deeper or shallower than with China, India or the Gulf states.", uses=["doc"]),
  dict(id="r7", part=2, name="weighting_undetermined", short="Values versus interests is undetermined", text="When values and interests pull in opposite directions, either ordering of relationships satisfies the document.", uses=["doc"]),
  dict(id="r8", part=2, name="conflict_needs_two_assumptions", short="A contradiction appears with A1 and A2 together", text="The calibration principle is violated only when two outside assumptions are added together. Either one alone is consistent.", uses=["doc", "A1", "A2"]),
  dict(id="r9", part=2, name="implicit_ranking", short="Labels imply an unstated ranking", text="If labels track depth, Israel ranks below every labelled country on shared values or on shared interests.", uses=["doc", "A1"]),
  dict(id="r10", part=2, name="us_tension_needs_assumption", short="The U.S. passages collide only under A3", text="Most important bilateral relationship and not overly reliant on any one partner contradict each other only under A3.", uses=["doc", "A3"]),
 ],
 footnotes=[
  "Where the data comes from: the commitment list is the table in viewer/gen.py, which also generates NorthStar/Catalogue.lean. The plain-language wording of each result was written by hand.",
  "The proved status and axiom lists come from the lake build log for this project, saved in viewer/axioms.json.",
  "To reuse this page for another Lean project, replace the JSON block marked TEMPLATE DATA."],
 plain=dict(
  title="North Star: what a line-by-line check found",
  lead=f"North Star is the foreign policy statement Global Affairs Canada published in December 2026. This page reports a mechanical check of it: every commitment in the document was listed, {st['N']} in all, and tested to see whether they can all be kept at once.",
  statusOk="All the checks below were run by computer and passed.",
  statusWait="The computer checks have not been run yet. Treat everything below as provisional.",
  short=[
   f"The document does not contradict itself. All {st['N']} commitments can be true at the same time.",
   f"That is a low bar here. {st['positive']} of the {st['N']} are plain promises with no condition and no “will not”, and promises of that kind cannot conflict with each other on paper.",
   f"Only {st['num']} of the {st['N']} commitments state a number or a deadline.",
   "On some questions a reader might ask, the text gives no answer either way. Those are listed below."],
  kindsTitle="What kind of commitments are they?",
  kindsNote="Each commitment was sorted by its shape. Only promises with a condition or a “not” can ever clash with another promise.",
  kinds=[dict(form="plain", label="plain promises", explain="Canada will do something, with no condition attached."),
         dict(form="conditional", label="promises with a condition", explain="Canada will do something if, when or where something else holds."),
         dict(form="negation", label="promises not to do something", explain="Canada will not do something.")],
  issuesTitle="Things the document leaves open",
  issuesNote="These are not errors. They are questions the wording does not settle, or settles only if you add an assumption the document does not make.",
  findings=[
   dict(title="Almost nothing can be measured",
        text=f"{st['num']} of {st['N']} commitments give a number, and the same {st['num']} give a deadline. The rest cannot be marked as kept or broken by a date."),
   dict(title="Where Israel stands is not settled by the text",
        text="The document gives several countries a partnership label and gives Israel none. Nothing in it fixes whether the relationship with Israel is closer or more distant than the one with China, India or the Gulf states. Either reading fits the text."),
   dict(title="Values or interests first: the text does not say",
        text="When shared values and shared interests point in opposite directions, the document does not say which decides how close a relationship should be. Either order fits the text."),
   dict(title="A contradiction appears only with two added assumptions",
        text="The document says relationships are matched to shared values and interests. That principle is broken only if you assume both that a partnership label means a closer relationship and that Israel shares at least as much with Canada as a labelled country does. The document states neither. With only one of them, there is no conflict."),
   dict(title="The United States passages clash only under a strong assumption",
        text="The document calls the United States relationship the most important one and also says Canada should not be overly reliant on any one partner. These collide only if “most important” is taken to mean “overly reliant”. The document does not define “overly reliant”."),
   dict(ok=True, title="All the commitments can be kept at once",
        text=f"There is at least one way for all {st['N']} commitments to be true together, so none of them rules out another."),
   dict(ok=True, title="The relationship commitments fit together",
        text="The fourteen commitments about relationships with other countries, looked at in more detail, can also all hold at once."),
   dict(ok=True, title="One idea is both promised and used as a condition, without conflict",
        text="“Canada remains engaged” is the only idea that is promised in one place and used as a condition in another. Those uses do not clash.")],
  limits=[
   "It checks whether the commitments can logically hold together, not whether they are wise or likely to be kept.",
   "Vague promises rarely contradict each other on paper, so finding no contradiction is weak evidence that the policy is coherent.",
   "The checking program (Lean) confirms the logic was done correctly. It cannot confirm that each sentence was read correctly. Deciding what counts as a commitment, and what shape each one has, was done by hand.",
   "The questions about Israel, values and interests, and the United States were picked in advance from a conversation about the document. They are fair tests, but they are not a neutral audit.",
   "Which checks to run was chosen by the AI that did this work, not by the government and not by the person who asked for it."],
  lookupTitle="Look up a commitment",
  lookupNote="Type a word to see matching commitments and what kind each one is.",
  lookupPlaceholder="For example: Arctic, trade, defence"))
