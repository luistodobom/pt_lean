"""Add the Series I acts that DRE does not consolidate, from the DRE data dump, to data/dre.sqlite3.

The dump (data/raw/DRE.sqlite3) has each act's text as originally published (HTML paragraphs).
Acts already present from DRE's consolidated set are skipped: the consolidated version always wins.
Rows get acts.source = 'dump'. Their articles carry the original text; whether an article or a whole act
was later revoked or amended is derived separately (tools/dump_status.py) from the other acts' text.

Run after tools/dre_articles.py (which rebuilds the tables).
"""
import html
import json
import re
import sqlite3
import sys

sys.path.insert(0, "tools")
from textutil import subdivisions  # noqa: E402

DUMP = "file:data/raw/DRE.sqlite3?mode=ro"

# dump doc_type (case/accents vary) -> key prefix used by the DRE pipeline and by tools/cites.py
TYPES = [
    (r"lei", "Lei"), (r"decreto-lei", "DL"), (r"portaria", "Portaria"), (r"decreto", "Decreto"),
    (r"resolu[çc][ãa]o do conselho de ministros", "RCM"), (r"resolu[çc][ãa]o da assembleia da rep[úu]blica", "RAR"),
    (r"despacho normativo", "DN"), (r"decreto regulamentar", "DR"), (r"decreto regulamentar regional", "DRR"),
    (r"decreto legislativo regional", "DLR"), (r"lei org[âa]nica", "LO"), (r"lei constitucional", "LC"),
    (r"decreto regional", "DRg"),
]
# not normative / no own articles worth formalizing
SKIP = re.compile(r"rectifica|retifica|nova publica|sum[áa]rio|suplemento|errata|ac[óo]rd[ãa]o|parecer|mapa|lista|anúncio|anuncio", re.I)

ART = re.compile(r"^(?:Artigo|ARTIGO|Art\.º|Art\.)\s*(\d+)\s*\.?\s*[º°o]?(?:\s*-\s*([A-Z]{1,2}))?\s*(?:\.|$|\s*-?\s*(.*))$")
UNICO = re.compile(r"^(?:Artigo|ARTIGO)\s+[úÚuU]nico\s*\.?\s*(.*)$")
ANEXO = re.compile(r"^(?:ANEXO|Anexo)(?:\s+[IVXLC\d]+)?\s*(?:\(.*\))?\s*$")


def prefix(doc_type):
    t = doc_type.strip().lower()
    for rx, k in TYPES:
        if re.fullmatch(rx, t):
            return k
    words = doc_type.split()
    if doc_type.isupper():
        words = [w.lower() for w in words]
    return " ".join([words[0][:1].upper() + words[0][1:]] + words[1:])


def key_of(doc_type, number, date):
    num = (number or "").strip().replace(" ", "")
    m = re.fullmatch(r"(\d+(?:-[A-Za-z]{1,2})?)(?:/(\d{2,4}))?(?:/([AaMm]))?", num)
    if not m:
        return None
    yr = int(m.group(2)) if m.group(2) else int(date[:4])
    if yr < 100:
        yr += 1900 if yr > 30 else 2000
    return f"{prefix(doc_type)} {m.group(1).upper()}/{yr}" + (f"/{m.group(3).upper()}" if m.group(3) else "")


def paragraphs(h):
    h = re.sub(r"<br\s*/?>", "\n", h or "", flags=re.I)
    out = []
    for p in re.split(r"</p>|</div>|</li>|</tr>|\n", h, flags=re.I):
        p = re.sub(r"</td>", " | ", p, flags=re.I)
        t = html.unescape(re.sub(r"<[^>]+>", "", p)).strip()
        if t:
            out.append(re.sub(r"[ \t\xa0]+", " ", t))
    return out


QUOTE_INTRO = re.compile(r"(?:reda[cç]?[çc][ãa]o|seguintes?\s+(?:artigos?|n[úu]meros?|al[íi]neas?|disposi[çc][õo]es|termos)|aditad[oa]s?\s+[^:]{0,200}|o\s+seguinte)\s*:\s*$", re.I)


def articles(paras):
    """Split into (ctx, label, epigraph, text).

    Amending acts quote the new wording of other acts' articles. Text inside «…» stays in the quoting article.
    Older texts quote without «…»: after "… passa a ter a seguinte redacção:" any article heading out of the
    act's own sequence (or repeating a label) is part of the quote, not a new article of this act."""
    arts, cur, depth, ctx, n_anexo = [], None, 0, "decreto", 0
    expected, quoting, seen = 1, False, set()
    for p in paras:
        if depth == 0:
            m, u = ART.match(p), UNICO.match(p)
            if ANEXO.match(p):
                n_anexo += 1
                ctx = "anexo" if n_anexo == 1 else f"anexo{n_anexo}"
                cur, expected, quoting = None, 1, False
                continue
            if m or u:
                label = "único" if u else str(int(m.group(1))) + ("-" + m.group(2) if m.group(2) else "")
                base = None if u else int(m.group(1))
                own = (ctx, label) not in seen and (not quoting or base == expected or (base == expected - 1 and m.group(2)))
                if own:
                    rest = (u.group(1) if u else (m.group(3) or "")).strip(" -")
                    cur = {"ctx": ctx, "label": label, "epigraph": rest if rest and len(rest) < 200 else "", "lines": []}
                    if rest and len(rest) >= 200:
                        cur["lines"].append(rest)
                    arts.append(cur)
                    seen.add((ctx, label))
                    quoting = False
                    if base is not None and not m.group(2):
                        expected = base + 1
                    depth = max(depth + p.count("«") - p.count("»"), 0)
                    continue
        if cur is not None:
            # a short line right after the heading, not numbered, is the epigraph
            if not cur["lines"] and not cur["epigraph"] and len(p) < 160 and not re.match(r"^(\d+\s*[-–.]|[a-z]\))", p) and depth == 0:
                cur["epigraph"] = p
            else:
                cur["lines"].append(p)
            if depth == 0 and QUOTE_INTRO.search(p):
                quoting = True
        depth = max(depth + p.count("«") - p.count("»"), 0)
    return [(a["ctx"], a["label"], a["epigraph"], "\n".join(a["lines"])) for a in arts]


def main():
    db = sqlite3.connect("data/dre.sqlite3")
    cols = [r[1] for r in db.execute("pragma table_info(acts)")]
    if "source" not in cols:
        db.execute("alter table acts add column source text default 'dre'")
    db.execute("delete from frags where act_id in (select id from acts where source='dump')")
    db.execute("delete from acts where source='dump'")
    have = {k for (k,) in db.execute("select key from acts where key is not null")}
    src = sqlite3.connect(DUMP, uri=True)
    n_acts = n_arts = skipped_cons = skipped_type = no_text = dup = 0
    seen = set()
    q = """select d.id, d.doc_type, d.number, d.date, d.notes, d.source, t.text from dreapp_document d
           left join dreapp_documenttext t on t.document_id = d.id where d.series = 1 order by d.date, d.id"""
    for did, dt, num, date, notes, source, text in src.execute(q):
        if SKIP.search(dt):
            skipped_type += 1
            continue
        key = key_of(dt, num, date)
        if key and key in have:
            skipped_cons += 1
            continue
        if key in seen:
            dup += 1
            key = None  # same designation twice in the dump: keep the act, but it cannot be cited by key
        if key:
            seen.add(key)
        if not text or len(text) < 50:
            no_text += 1
            db.execute("insert into acts(url, tipo, ano, frag_id, key, title, eli, latest_vigor, n_articles, source) values (?,?,?,?,?,?,?,?,?,?)",
                       (f"dump:{did}", dt, int(date[:4]), "", key, f"{dt} n.º {num} - {source}", "", date, 0, "dump"))
            continue
        arts = articles(paragraphs(text))
        cur = db.execute("insert into acts(url, tipo, ano, frag_id, key, title, eli, latest_vigor, n_articles, source) values (?,?,?,?,?,?,?,?,?,?)",
                         (f"dump:{did}", dt, int(date[:4]), "", key, f"{dt} n.º {num} - {source}", "", date, len(arts), "dump"))
        aid = cur.lastrowid
        if not arts:  # unstructured act: keep the whole text as one fragment
            db.execute("insert into frags values (?,?,?,?,?,?,?,?,?,?,?,?,?,?)",
                       (aid, 0, "Texto", "", "Diploma", "corpo", (notes or "")[:300], "\n".join(paragraphs(text)), "[]", None, 0, date, "", ""))
        for o, (ctx, label, epi, body) in enumerate(arts):
            db.execute("insert into frags values (?,?,?,?,?,?,?,?,?,?,?,?,?,?)",
                       (aid, o, "Artigo", label, f"Diploma > {ctx} > Artigo {label}", ctx, epi, body,
                        json.dumps(subdivisions(body)), None, 0, date, "", ""))
        n_acts += 1
        n_arts += len(arts)
        if n_acts % 20000 == 0:
            db.commit()
            print(n_acts, n_arts, file=sys.stderr)
    db.commit()
    print(f"dump acts with text {n_acts}, articles {n_arts}, without text {no_text}, already consolidated {skipped_cons}, "
          f"skipped types {skipped_type}, duplicate designations {dup}")


if __name__ == "__main__":
    main()
