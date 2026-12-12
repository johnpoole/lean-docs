"""Build a project's results page from the shared template.

Usage:
    python tools/build_viewer.py <project-folder> [path-to-lake-build-log]

With a build log, the log is checked first. If it shows a successful build,
the axiom lines printed by `#print axioms` are saved to
<project>/viewer/axioms.json and the page is marked as built. If the log
shows a failed build, axioms.json is removed and the page says so.
Without a log, the existing axioms.json (if any) is used.

Each project supplies <project>/viewer/viewer_data.py with:
    TITLE   - the page title
    SEARCH  - a short description of the page
    data(built) -> dict   - everything the template shows

If the data has a "plain" key, the script also writes viewer/plain.html from
tools/template_plain.html: a separate page for readers who do not know Lean.
viewer/index.html is unaffected by it.
"""
import importlib.util, io, contextlib, json, os, re, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

def read_log(path):
    text = open(path, encoding='utf-8', errors='replace').read()
    ok = 'Build completed successfully' in text and 'error:' not in text
    axioms = {}
    for m in re.finditer(r"'[\w.]*?\.(\w+)' (does not depend on any axioms|depends on axioms: \[(.*?)\])", text, re.S):   # a long axiom list wraps onto the next line
        axioms[m.group(1)] = [] if m.group(3) is None else [a.strip() for a in m.group(3).split(',')]
    v = re.search(r'version (\d+\.\d+\.\d+)', text) or re.search(r'lean-?4?[-/ :v]*(\d+\.\d+\.\d+)', text)
    return ok, axioms, (v.group(1) if v else None)

def main():
    if len(sys.argv) < 2:
        sys.exit(__doc__)
    proj = os.path.join(ROOT, sys.argv[1].rstrip('/\\'))
    vdir = os.path.join(proj, 'viewer')
    axp = os.path.join(vdir, 'axioms.json')
    if len(sys.argv) > 2:
        ok, axioms, lean = read_log(sys.argv[2])
        if ok:
            tc = open(os.path.join(proj, 'lean-toolchain')).read().strip().split(':')[-1].lstrip('v')
            json.dump(dict(lean=lean or tc, axioms=axioms), open(axp, 'w'), indent=1)
        elif os.path.exists(axp):
            os.remove(axp)
    rec = json.load(open(axp)) if os.path.exists(axp) else None
    built = rec is not None
    sys.path.insert(0, vdir)
    spec = importlib.util.spec_from_file_location('viewer_data', os.path.join(vdir, 'viewer_data.py'))
    mod = importlib.util.module_from_spec(spec)
    with contextlib.redirect_stdout(io.StringIO()):
        spec.loader.exec_module(mod)
        data = mod.data(built)
    data['meta']['buildOk'] = built
    data['meta']['buildStatus'] = 'Build passed' if built else 'Not built yet'
    if built:
        data['meta']['pills'].insert(0, 'Lean ' + rec['lean'])
    for r in data['results']:
        r['axioms'] = rec['axioms'].get(r['name']) if built else None
    def page(template, d, title):
        t = open(os.path.join(ROOT, 'tools', template), encoding='utf-8').read()
        t = t.replace('__TITLE__', title).replace('__SEARCH__', mod.SEARCH)
        return t.replace('__DATA__', json.dumps(d, ensure_ascii=False).replace('</', '<\\/'))
    plain = data.pop('plain', None)
    open(os.path.join(vdir, 'index.html'), 'w', encoding='utf-8').write(page('template.html', data, mod.TITLE))
    if plain:      # a separate page for readers who do not know Lean
        d = dict(meta=data['meta'], forms=data['forms'], entries=data['entries'], plain=plain)
        open(os.path.join(vdir, 'plain.html'), 'w', encoding='utf-8').write(page('template_plain.html', d, plain['title']))
    missing = [r['name'] for r in data['results'] if built and r['axioms'] is None]
    print(f"wrote {os.path.relpath(os.path.join(vdir, 'index.html'), ROOT)}: {len(data['entries'])} entries, built = {built}")
    if missing:
        print('no #print axioms line found for:', ', '.join(missing))

if __name__ == '__main__':
    main()
