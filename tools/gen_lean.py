"""Generate the Lean formalization and kernel-checkable findings from data/dre.sqlite3.

Gen/Acts/S<NNN>.lean     every consolidated diploma with a key: articles (ctx, label, status, vigor, refs)
Gen/Findings/<Kind><NNN>.lean   one theorem per finding, proved `by decide +kernel`
results/findings.jsonl   every finding with its evidence (text snippets, DRE descriptions)

Finding kinds
  DeadRef     in-force article cites an article DRE marks revoked
  WillBreak   in-force article cites an article whose already-published revocation takes effect later
  StaleCodeRef in-force article cites a code by name, by numbering of an earlier code the current one replaced
  MissingRef  in-force article cites an article the target diploma does not have
  BadDate     in-force text contains a date that does not exist (e.g. 31 de abril)
  RepeatedWord  a word repeated by mistake ("do do")
  EbfSunset   EBF benefit (Parts II–III, not excepted, no own end date) in force > 5 years: art. 3.º n.º 1 sunset
  Obsolete    in-force text still using escudos/contos, an abolished tax, or an abolished tax authority
  Spent       short in-force provision limited in time ("até 31 de dezembro de 2008") whose dates are all past
"""
import json, os, re, shutil, sqlite3, sys
from collections import defaultdict

SNAP = "2026-12-09"
SHARD = 60
db = sqlite3.connect("data/dre.sqlite3")


def q(s):
    return '"' + (s or "").replace("\\", "\\\\").replace('"', '\\"').replace("\n", " ") + '"'


acts = db.execute("select id, key, title from acts where key is not null and n_articles > 0 order by id").fetchall()
key2id = {}
for i, k, t in acts:
    key2id.setdefault(k, i)
arts = defaultdict(list)
for aid, ctx, label, rev, vigor, ordn in db.execute("select act_id, ctx, label, revoked, vigor, ord from frags where kind='Artigo' order by act_id, ord"):
    arts[aid].append((ctx, label, rev, vigor))
refs = defaultdict(list)
for aid, ctx, label, n, tk, tl, ts, how, snip in db.execute("select aid_, ctx_, label_, n_, tk_, tl_, ts_, replace(how,'+inh','') as how, snip_ from (select act_id aid_, ctx ctx_, label label_, n n_, tgt_key tk_, tgt_label tl_, tgt_sub ts_, how, snippet snip_ from refs) where how in ('act','name','self','internal','act+inh','name+inh')"):
    if tk in key2id:
        refs[(aid, ctx, label)].append((tk, tl, ts, ctx if how == "internal" else "", how, snip))


def status(rev, vigor):
    if rev:
        return ".toBeRevoked" if vigor and vigor > SNAP else ".revoked"
    return ".scheduled" if vigor and vigor > SNAP else ".inForce"


# ---------- acts ----------
for d in ("Gen/Acts", "Gen/Findings"):
    shutil.rmtree(d, ignore_errors=True)
    os.makedirs(d)
shard_of = {}
for s in range(0, len(acts), SHARD):
    chunk = acts[s: s + SHARD]
    n = s // SHARD
    out = ["import PtLaw.Basic", "set_option maxRecDepth 100000", "namespace PtLaw.Acts", "open PtLaw", ""]
    for aid, key, title in chunk:
        if key2id[key] != aid:
            continue
        shard_of[aid] = n
        seen = set()
        items = []
        for ctx, label, rev, vigor in arts[aid]:
            if (ctx, label) in seen:
                continue
            seen.add((ctx, label))
            rs = []
            for tk, tl, ts, tctx, how, snip in refs.get((aid, ctx, label), []):
                r = (tk, tl, ts, tctx)
                if r not in rs:
                    rs.append(r)
            rl = ", ".join(f"{{ act := {q(a)}, art := {q(b)}, sub := {q(c)}, ctx := {q(d)} }}" for a, b, c, d in rs)
            items.append(f"    {{ ctx := {q(ctx)}, label := {q(label)}, status := {status(rev, vigor)}, vigor := {q(vigor)}, refs := [{rl}] }}")
        out.append(f"/-- {key}: {(title or '').replace('-/', '- /')[:150]} -/")
        out.append(f"def a{aid} : Act := {{ key := {q(key)}, title := {q((title or '')[:200])}, articles := [")
        out.append(",\n".join(items))
        out.append("] }")
        out.append("")
    out.append("end PtLaw.Acts")
    open(f"Gen/Acts/S{n:03d}.lean", "w", encoding="utf-8").write("\n".join(out))

# ---------- findings ----------
idx = {}
for aid in shard_of:
    d = defaultdict(list)
    for ctx, label, rev, vigor in arts[aid]:
        d[label].append((ctx, rev, vigor))
    idx[aid] = d


def tgt_status(tid, label, ctx):
    rows = idx[tid].get(label, [])
    if ctx:
        rows = [r for r in rows if r[0] == ctx]
    else:
        # same lookup as Act.statusOf in Lean: corpo, then anexo, then decreto; never another annex
        rows = next(([r for r in rows if r[0] == c] for c in ("corpo", "anexo", "decreto") if any(r[0] == c for r in rows)), [])
    if not rows:
        return None
    if rows[0][1]:
        return "toBeRevoked" if rows[0][2] and rows[0][2] > SNAP else "revoked"
    return "inForce"


AMENDING = re.compile(r"(?:é|são|ficam?)\s+(?:expressamente\s+)?revogad|\brevoga(?:m)?-se|passa(?:m)?\s+a\s+ter\s+a\s+seguinte\s+reda|proced\w*\s+[àa]\s+(?:\S+\s+)?altera[çc][ãa]o\s+d|(?:é|são)\s+aditad[oa]s?|passa(?:m)?\s+a\s+constituir|(?:é|são)\s+renumerad|(?:é|são)\s+republicad|com\s+a\s+seguinte\s+reda", re.I)
EMBEDDED = re.compile(r"ARTIGO\s+\d+|\bArt\.\s*\d+\.?\s*º?\s|Artigo\s+\d+\.º(?:-[A-Z])?\s*(?:\n|\s+[A-ZÁÉÍÓÚ\[])")
src_text, nested = {}, set()
for aid, ctx, label, text in db.execute("select act_id, ctx, label, text from frags where kind='Artigo'"):
    src_text[(aid, ctx, label)] = text
    if EMBEDDED.search(text):
        nested.add(aid)
# a cite that borrowed the act named after the next cite ("artigo 145.º-U e ... artigo 16.º-C da Lei X") may belong to
# another act: good enough for a revoked target, too weak to claim the target lacks the article
inherited = {(a, c, l, k, t) for a, c, l, k, t in db.execute("select act_id, ctx, label, tgt_key, tgt_label from refs where how like '%+inh'")}
# internal cites: the decree part often points at the annexed regime and vice versa, so a label present in any
# part counts; acts approving treaties (RAR, PR decrees, Decretos) and ERSE directives cite the instrument they carry
TREATY_TIPOS = {"resolucao-assembleia-republica", "decreto-presidente-republica", "decreto", "diretiva", "diretiva-erse"}
tipo_of = dict(db.execute("select id, tipo from acts"))
# non-consolidated targets carry their published text only: articles added later by amendment are absent,
# so "missing article" is never claimed for them (revocations derived by tools/dump_status.py still are)
source_of = dict(db.execute("select id, coalesce(source, 'dre') from acts"))
key_of_id = dict(db.execute("select id, key from acts"))
multi_annex = {a for (a,) in db.execute("select distinct act_id from frags where ctx like 'anexo_%' and kind='Artigo'")}
year_of = dict(db.execute("select id, ano from acts"))
labels_any = {}
for a_, l_ in db.execute("select act_id, label from frags where kind='Artigo'"):
    labels_any.setdefault(a_, set()).add(l_)
findings = []
for (aid, ctx, label), rl in refs.items():
    if aid not in shard_of:
        continue
    src = [x for x in arts[aid] if x[0] == ctx and x[1] == label]
    if not src or src[0][2] or (src[0][3] and src[0][3] > SNAP):
        continue
    stext = src_text.get((aid, ctx, label), "")
    if AMENDING.search(stext) or not re.search(r"\d|único", label):
        continue  # an amending article cites the target's numbering by design; unnumbered fragments can't be addressed
    for tk, tl, ts, tctx, how, snip in rl:
        if how == "internal" and aid in nested:
            continue  # DRE stores this act's text with whole articles inside one fragment: internal lookups are unreliable
        tid = key2id[tk]
        if tid not in shard_of:
            continue
        if not tctx and tid in multi_annex:
            continue  # e.g. DL 287/2003 carries CIMI (anexo) and CIMT (anexo2): which code is meant is unknown
        st = tgt_status(tid, tl, tctx)
        if st == "revoked":
            desc = db.execute("select amended_by from frags where act_id=? and label=? and kind='Artigo' and revoked=1 limit 1", (tid, tl)).fetchone()
            own_key = key_of_id.get(aid)
            if desc and own_key and re.search(r"(?:pelo/a|\])\s*" + re.escape(own_key.split(" ", 1)[1]) + r"\b|" + re.escape(own_key) + r"\s+art\.", desc[0] or ""):
                continue  # the citing act itself revoked the target: a deliberate transitional reference
            findings.append({"kind": "DeadRef", "src": aid, "src_key": db.execute("select key from acts where id=?", (aid,)).fetchone()[0], "ctx": ctx, "label": label,
                             "ref": [tk, tl, ts, tctx], "tgt": tid, "how": how, "snippet": snip, "revoked_by": desc[0] if desc else ""})
        elif st == "toBeRevoked":
            desc = db.execute("select amended_by, vigor from frags where act_id=? and label=? and kind='Artigo' and revoked=1 limit 1", (tid, tl)).fetchone()
            findings.append({"kind": "WillBreak", "src": aid, "src_key": db.execute("select key from acts where id=?", (aid,)).fetchone()[0], "ctx": ctx, "label": label,
                             "ref": [tk, tl, ts, tctx], "tgt": tid, "how": how, "snippet": snip, "revoked_by": desc[0], "breaks_on": desc[1]})
        elif st is None and re.fullmatch(r"\d+(?:-[A-Z]{1,2})?", tl) and (aid, ctx, label, tk, tl) not in inherited \
                and how in ("act", "name") and source_of.get(tid) != "dump":  # internal/self lookups proved unreliable (tables, land-registry numbers, adapted acts)
            findings.append({"kind": "MissingRef", "src": aid, "src_key": db.execute("select key from acts where id=?", (aid,)).fetchone()[0], "ctx": ctx, "label": label,
                             "ref": [tk, tl, ts, tctx], "tgt": tid, "how": how, "snippet": snip})
MONTHS = {m: i + 1 for i, m in enumerate("janeiro fevereiro março abril maio junho julho agosto setembro outubro novembro dezembro".split())}
MONTHS.update({"marco": 3})
DATE = re.compile(r"\b(\d{1,2})\s+de\s+(janeiro|fevereiro|março|marco|abril|maio|junho|julho|agosto|setembro|outubro|novembro|dezembro)\s+de\s+(\d{4})\b", re.I)


def days(y, m):
    return 29 if m == 2 and (y % 4 == 0 and y % 100 != 0 or y % 400 == 0) else 28 if m == 2 else 30 if m in (4, 6, 9, 11) else 31


for aid, key, ctx, label, text, vigor in db.execute("""select f.act_id, a.key, f.ctx, f.label, f.text, f.vigor from frags f join acts a on a.id=f.act_id
                                                   where f.kind='Artigo' and f.revoked=0 and a.key is not null"""):
    if aid not in shard_of:
        continue
    for m in DATE.finditer(text):
        d, mo, y = int(m.group(1)), MONTHS[m.group(2).lower()], int(m.group(3))
        if d < 1 or d > days(y, mo):
            findings.append({"kind": "BadDate", "src": aid, "src_key": key, "ctx": ctx, "label": label, "date": [d, mo, y],
                             "snippet": text[max(0, m.start() - 120): m.end() + 80].replace("\n", " ")})

# repeated words and spent (time-limited, all dates past) provisions
# "se se" (salvo se se tratar) and "a a" are correct Portuguese; "d) e e)" is a list of alíneas
REP = re.compile(r"(?<!\S)(de|da|do|das|dos|o|os|as|e|em|no|na|nos|nas|que|para|por|com|ao|aos|um|uma|ou) \1 (?![a-z]\))", re.I)
LIMIT = re.compile(r"\b(?:at[ée]|durante|vigora\s+at[ée]|produz(?:em)?\s+efeitos\s+at[ée]|[ée]\s+aplic[áa]vel\s+at[ée]|no\s+ano\s+de|nos\s+anos\s+de)\b", re.I)
sd, sm, sy = 9, 12, 2026
for aid, key, ctx, label, text, vigor in db.execute("""select f.act_id, a.key, f.ctx, f.label, f.text, f.vigor from frags f join acts a on a.id=f.act_id
                                                   where f.kind='Artigo' and f.revoked=0 and a.key is not null"""):
    if aid not in shard_of or (vigor and vigor > SNAP):
        continue
    for m in REP.finditer(text):
        w = m.group(1)
        if m.group(0).split()[0] != m.group(0).split()[-1]:
            continue
        if w.lower() == "e" and re.search(r"(?:^|[\s,(])[A-Za-z]\)?,?\s*$", text[max(0, m.start() - 4): m.start()]):
            continue  # "a, b, c, d e e": a list of letters
        if re.search(r"(?:diferente|distint[oa]s?|igual|iguais|id[êe]ntic[oa]s?|semelhante|superior|inferior|aquel[ea]s?|al[ée]m|independentemente)\s*$", text[max(0, m.start() - 25): m.start()], re.I):
            continue
        snip = " " + text[max(0, m.start() - 100): m.end() + 60].replace("\n", " ") + " "
        findings.append({"kind": "RepeatedWord", "src": aid, "src_key": key, "ctx": ctx, "label": label, "word": w, "snippet": snip})
    dates = [(int(x.group(1)), MONTHS[x.group(2).lower()], int(x.group(3))) for x in DATE.finditer(text)]
    years = [int(y) for y in re.findall(r"\b(?:ano|anos)\s+(?:de\s+)?(\d{4})\b", text)]
    epi = db.execute("select epigraph from frags where act_id=? and ctx=? and label=? and kind='Artigo'", (aid, ctx, label)).fetchone()[0] or ""
    if re.search(r"entrada\s+em\s+vigor|produ[çc][ãa]o\s+de\s+efeitos|in[íi]cio\s+de\s+vig[êe]ncia", epi, re.I) or re.match(r"^(?:1\s*-\s*)?(?:O|A)\s+presente\s+\w+(?:-\w+)?\s+(?:entra\s+em\s+vigor|produz\s+efeitos)", text):
        continue
    if len(text) < 700 and LIMIT.search(text) and (dates or years):
        last = max([(y, mo, d) for d, mo, y in dates] + [(y, 12, 31) for y in years])
        if last < (sy, sm, sd):
            findings.append({"kind": "Spent", "src": aid, "src_key": key, "ctx": ctx, "label": label, "date": [last[2], last[1], last[0]],
                             "snippet": text[:300].replace("\n", " ")})

# ---------- tax-specific ----------
TAXCODES = {"Lei 82-E/2014", "Lei 2/2014", "DL 102/2008", "DL 215/1989", "DL 398/1998", "Lei 15/2001", "DL 433/1999",
            "Lei 150/1999", "DL 287/2003", "DL 73/2010", "Lei 22-A/2007", "Lei 110/2009"}
taxy = {}
for aid, key, n, t in db.execute("""select a.id, a.key, count(*), sum((f.text like '%imposto%') + (f.text like '%tribut%') + (f.text like '%fiscal%'))
                                   from frags f join acts a on a.id=f.act_id where f.kind='Artigo' and a.key is not null group by a.id"""):
    taxy[aid] = key in TAXCODES or (t or 0) / max(1, n) > 0.6

# EBF art. 3.º sunset
ebf = key2id.get("DL 215/1989")
OWN_END = re.compile(r"(?:vigora|vigoram|aplica-se|aplicam-se|aplic[áa]ve(?:l|is)|produz(?:em)?\s+efeitos|concedid[oa]s?|beneficia[rm]?)[^.]{0,160}?at[ée]\s+(?:\d{1,2}\s+de\s+\w+\s+de\s+\d{4}|ao\s+(?:fim|final)|\d{4})|\bat[ée]\s+31\s+de\s+dezembro\s+de\s+\d{4}|per[íi]odos?\s+de\s+tributa[çc][ãa]o\s+que\s+se\s+inici(?:e|em)\s+at[ée]", re.I)
if ebf in shard_of:
    for ctx, label, path, epi, text, vigor, rev in db.execute("select ctx, label, path, epigraph, text, vigor, revoked from frags where act_id=? and kind='Artigo' and ctx='anexo'", (ebf,)):
        if rev or not vigor or vigor > SNAP or vigor < "1900-01-02":
            continue
        if not re.search(r"> Parte (?:II|III) >", path) or re.search(r"> Parte II > Cap[íi]tulo V >", path):
            continue
        if label in ("16", "17", "18", "21", "22", "22-A", "23", "24", "27", "32", "44", "60", "66-A") or OWN_END.search(text):
            continue
        y, mo, d = map(int, vigor.split("-"))
        if (y + 5, mo, d) < (2026, 12, 9):
            findings.append({"kind": "EbfSunset", "src": ebf, "src_key": "DL 215/1989", "ctx": ctx, "label": label, "vigor": vigor,
                             "epigraph": epi, "path": path, "tax": True, "snippet": text[:300].replace("\n", " ")})

# obsolete terms in in-force text
OBSOLETE = [("currency", r"\bescudos\b|\d\$\d\d|\b\d+(?:\.\d{3})*\s+contos\b"),
            ("abolished-tax", r"contribui[çc][ãa]o\s+aut[áa]rquica|imposto\s+municipal\s+de\s+sisa|\bsisa\b|imposto\s+sobre\s+as\s+sucess[õo]es\s+e\s+doa[çc][õo]es|contribui[çc][ãa]o\s+industrial|imposto\s+profissional|imposto\s+de\s+capitais|imposto\s+autom[óo]vel|imposto\s+municipal\s+sobre\s+ve[íi]culos|imposto\s+de\s+circula[çc][ãa]o|imposto\s+de\s+camionagem"),
            ("abolished-body", r"Dire[c]?[çc][ãa]o-Geral\s+dos\s+Impostos|Dire[c]?[çc][ãa]o-Geral\s+das\s+Contribui[çc][õo]es\s+e\s+Impostos|\bDGCI\b|Dire[c]?[çc][ãa]o-Geral\s+das\s+Alf[âa]ndegas|\bDGAIEC\b")]
for aid, key, ctx, label, epi, text, vigor in db.execute("""select f.act_id, a.key, f.ctx, f.label, f.epigraph, f.text, f.vigor from frags f join acts a on a.id=f.act_id
                                                         where f.kind='Artigo' and f.revoked=0 and a.key is not null"""):
    if aid not in shard_of or (vigor and vigor > SNAP) or re.search(r"transit|revogat|refer[êe]ncias|remiss", epi or "", re.I):
        continue
    for sub, rx in OBSOLETE:
        m = re.search(rx, text, re.I)
        if m and not re.search(r"revog|substitu|extin|abolid|em\s+vez|anterior|que\s+vigorou", text[max(0, m.start() - 150): m.end() + 80], re.I):
            findings.append({"kind": "Obsolete", "sub": sub, "src": aid, "src_key": key, "ctx": ctx, "label": label, "term": m.group(0), "tax": taxy.get(aid, False),
                             "snippet": " " + text[max(0, m.start() - 120): m.end() + 80].replace("\n", " ") + " "})

# a republishing act's annex is a copy of another act's text: findings belong to that act, not to the copy
REPUB = re.compile(r"(?:é|são)\s+republicad|republica-se|\brepublica\s+(?:o|a)\b|republica[çc][ãa]o", re.I)
repub = {a for a, t in db.execute("select act_id, text from frags where ctx='decreto' and kind='Artigo' and (text like '%republica%')") if REPUB.search(t)}
findings = [f for f in findings if not (f["src"] in repub and f["ctx"].startswith("anexo"))]
for f in findings:
    f.setdefault("tax", taxy.get(f["src"], False))
    if f["kind"] == "MissingRef" and f.get("how") == "name" and year_of[f["tgt"]] > year_of[f["src"]]:
        f["kind"] = "StaleCodeRef"   # written against an earlier code of the same name; that numbering no longer exists

# group into files by source shard so each file imports few act shards
by_file = defaultdict(list)
for i, f in enumerate(findings):
    f["id"] = f"{f['kind']}_{i}"
    by_file[(f["kind"], shard_of[f["src"]])].append(f)
for (kind, n), fs in by_file.items():
    imports = {shard_of[f["src"]] for f in fs} | {shard_of[f["tgt"]] for f in fs if "tgt" in f}
    out = ["import PtLaw.Basic"] + [f"import Gen.Acts.S{x:03d}" for x in sorted(imports)] + ["namespace PtLaw.Findings", "open PtLaw PtLaw.Acts", ""]
    for f in fs:
        out.append(f"/-- {f['src_key']} art. {f['label']} ({f['ctx']}): {f['snippet'][:220].replace('-/', '- /')} -/")
        if kind in ("DeadRef", "MissingRef", "WillBreak", "StaleCodeRef"):
            tk, tl, ts, tc = f["ref"]
            pred = {"DeadRef": "citesRevoked", "MissingRef": "citesMissing", "StaleCodeRef": "citesMissing", "WillBreak": "citesSoonRevoked"}[kind]
            out.append(f"theorem {f['id']} : {pred} a{f['src']} {q(f['ctx'])} {q(f['label'])} a{f['tgt']} "
                       f"{{ act := {q(tk)}, art := {q(tl)}, sub := {q(ts)}, ctx := {q(tc)} }} := by decide +kernel")
        elif kind == "BadDate":
            d, mo, y = f["date"]
            out.append(f"theorem {f['id']} : impossibleDate {d} {mo} {y} := by decide")
        elif kind == "RepeatedWord":
            out.append(f"theorem {f['id']} : repeatedWord {q(f['snippet'])} {q(f['word'])} := by decide +kernel")
        elif kind == "EbfSunset":
            y, mo, d = map(int, f["vigor"].split("-"))
            out.append(f"theorem {f['id']} : ebfPastSunset a{f['src']} {q(f['label'])} {y} {mo} {d} ∧ a{f['src']}.vigorIn \"anexo\" {q(f['label'])} = some {q(f['vigor'])} := by decide +kernel")
        elif kind == "Obsolete":
            out.append(f"theorem {f['id']} : mentionsObsolete a{f['src']} {q(f['ctx'])} {q(f['label'])} {q(f['snippet'])} {q(f['term'])} := by decide +kernel")
        elif kind == "Spent":
            d, mo, y = f["date"]
            out.append(f"theorem {f['id']} : dateBefore {d} {mo} {y} snapshot.1 snapshot.2.1 snapshot.2.2 := by decide")
        out.append("")
    out.append("end PtLaw.Findings")
    open(f"Gen/Findings/{kind}{n:03d}.lean", "w", encoding="utf-8").write("\n".join(out))
with open("results/findings.jsonl", "w", encoding="utf-8") as h:
    for f in findings:
        h.write(json.dumps(f, ensure_ascii=False) + "\n")
from collections import Counter
print("acts", len(shard_of), "shards", len(set(shard_of.values())), "findings", Counter(f["kind"] for f in findings))
