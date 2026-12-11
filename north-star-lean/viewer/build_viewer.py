# Rebuilds index.html from template.html and the commitment table in gen.py.
# Run:  python build_viewer.py
import json, os, importlib.util, io, contextlib
spec = importlib.util.spec_from_file_location('gen', os.path.join(os.path.dirname(os.path.abspath(__file__)),'gen.py'))
g = importlib.util.module_from_spec(spec)
with contextlib.redirect_stdout(io.StringIO()): spec.loader.exec_module(g)
entries=[]
for i,(e,f) in enumerate(zip(g.E,g.F)):
    form = 'conditional' if g.has('imp',f) else 'negation' if g.has('neg',f) else 'plain'
    entries.append(dict(n=i+1,page=e[0],will=bool(e[1]),quote=e[2],form=form,
        alsoNegation=bool(form=='conditional' and g.has('neg',f)),
        number=bool(e[4]),date=bool(e[5]),counterpart=bool(e[6])))
st=g.st
data=dict(
 meta=dict(title="North Star in Lean",
   subtitle="A Lean 4 formalization of North Star: Canada's Foreign Policy (Global Affairs Canada, December 2026)",
   buildStatus="Build passed", pills=["Lean 4.36.0","Built 2026-12-11","No project-specific axioms"],
   caveat="Lean checked the logic of this formalization. It did not check that the formalization captures what the prose means. Deciding what counts as a commitment, and how to code each one, was done by hand."),
 tiles=[dict(value=str(st['N']),label="commitments catalogued, in page order"),
        dict(value=str(st['positive']),label="plain promises with no condition or negation"),
        dict(value=str(st['nonpos']),label="conditional or negative, the only ones that could conflict"),
        dict(value=str(st['num']),label="state a number or a deadline")],
 defaultEntry=61,
 entries=entries,
 parts=[dict(id=1,title="Part 1: neutral pass",note="Every commitment in page order. No question was chosen in advance."),
        dict(id=2,title="Part 2: targeted tests",note="Questions picked in advance from a conversation about the document. Valid, but not a neutral audit.")],
 inputs=[dict(id="doc",kind="document",short="the document",label="The document's own commitments"),
         dict(id="A1",kind="assumption",short="A1",label="A1: labels track relationship depth",
              text="A country the document gives a partnership label has a deeper relationship than one it gives none. The document never says this."),
         dict(id="A2",kind="assumption",short="A2",label="A2: Israel shares at least as much",
              text="Israel shares Canada's values and interests at least as much as a labelled country does. A contested premise from outside the document, included only to show what follows from it."),
         dict(id="A3",kind="assumption",short="A3",label="A3: most important means overly reliant",
              text="Whichever relationship is the most important is one Canada is overly reliant on. Deliberately strong. The document does not define overly reliant.")],
 results=[
  dict(id="r1",part=1,name="catalogue_satisfiable",short="No contradiction among all 100",text="All 100 commitments can be true at the same time, so the document does not contradict itself.",axioms=[],uses=["doc"]),
  dict(id="r2",part=1,name="positive_true",short="Plain promises cannot conflict",text="Plain positive promises can never contradict each other. This holds for any document, which is why 88 of the 100 are safe by construction.",axioms=[],uses=[]),
  dict(id="r3",part=1,name="only_engagement_is_mixed",short="Only one proposition is both promised and conditioned on",text="Exactly one proposition is both promised and used as a condition: Canada remains engaged. Those uses do not conflict.",axioms=[],uses=["doc"]),
  dict(id="r4",part=1,name="count_with_number",short="3 of 100 state a number or deadline",text="Three of the 100 commitments state a number, and the same three state a deadline.",axioms=None,uses=["doc"]),
  dict(id="r5",part=2,name="consistent",short="Relationship commitments are consistent",text="The fourteen relationship commitments, modelled in more detail, can all hold at once.",axioms=["propext"],uses=["doc"]),
  dict(id="r6",part=2,name="israel_depth_undetermined",short="Israel's place is undetermined",text="The text does not fix whether the relationship with Israel is deeper or shallower than with China, India or the Gulf states.",axioms=["propext"],uses=["doc"]),
  dict(id="r7",part=2,name="weighting_undetermined",short="Values versus interests is undetermined",text="When values and interests pull in opposite directions, either ordering of relationships satisfies the document.",axioms=["propext"],uses=["doc"]),
  dict(id="r8",part=2,name="conflict_needs_two_assumptions",short="A contradiction appears with A1 and A2 together",text="The calibration principle is violated only when two outside assumptions are added together. Either one alone is consistent.",axioms=[],uses=["doc","A1","A2"]),
  dict(id="r9",part=2,name="implicit_ranking",short="Labels imply an unstated ranking",text="If labels track depth, Israel ranks below every labelled country on shared values or on shared interests.",axioms=[],uses=["doc","A1"]),
  dict(id="r10",part=2,name="us_tension_needs_assumption",short="The U.S. passages collide only under A3",text="Most important bilateral relationship and not overly reliant on any one partner contradict each other only under A3.",axioms=None,uses=["doc","A3"]),
 ],
 footnotes=[
  "Where the data comes from: the commitment list is the same table that generated NorthStar/Catalogue.lean. The proved status and axiom lists come from Lean's build log for this project. The plain-language wording of each result was written by hand.",
  "Not automatic yet: this page does not read Lean's output directly. After a change to the Lean project, the JSON block in this file has to be regenerated.",
  "To reuse this page for another Lean project, replace the one JSON block marked TEMPLATE DATA. Its sections are meta, tiles, entries, parts, inputs and results."])
here=os.path.dirname(os.path.abspath(__file__))
html=open(os.path.join(here,'template.html'),encoding='utf-8').read().replace('__DATA__', json.dumps(data, ensure_ascii=False).replace('</','<\\/'))
open(os.path.join(here,'index.html'),'w',encoding='utf-8').write(html)
print('wrote index.html,', len(entries), 'entries')
