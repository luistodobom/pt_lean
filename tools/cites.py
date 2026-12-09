"""Parse Portuguese legal citations into designations, and instrument phrases into acts.

A designation run looks like
    [subalínea(s) i) da] [alínea(s) a) [, b) e c)] do|da] [n.º|n.os k [, j e l] do] artigo(s) N.º [, M.º e P.º | a Q.º]
with the post-positioned variant "artigo N.º, n.º k, alínea a)". It may be followed
by an instrument phrase ("do Código do IRS", "da Lei n.º 7/2009", "do presente
diploma") that applies to the whole run.

parse_cites(text) -> [Cite]; each Cite has the span, a list of (label, sub)
pairs (sub None = the whole article, else "n2", "n2/a", "a", "a/i"), the article
range endpoints if any, and the instrument phrase that follows it.
"""
import re
import unicodedata
from dataclasses import dataclass, field

LBL = r"\d+(?:\.\s*[º°o])?(?:-[A-Z]{1,2}\b)?"
ART_LIST = rf"{LBL}(?:\s*(?:,|e|a|ou)\s*(?:o\s+|os\s+)?{LBL})*"
ART_RE = re.compile(rf"\b(?:arts?\.|artigos?)\s+(?P<list>{ART_LIST})", re.I)
NUM_TOK = r"\d+(?:\.\s*[º°o])?"
NUM_RE = re.compile(rf"\bn\.\s*(?:[º°o]s?|os)\s+(?P<list>{NUM_TOK}(?:\s*(?:,|e|a|ou)\s*{NUM_TOK})*)\s*,?\s*(?:d[oa]s?)\s*$", re.I)
LET_RE = re.compile(r"\bal[íi]neas?\s+(?P<list>[a-z]{1,2}\)(?:\s*(?:,|e|a|ou)\s*[a-z]{1,2}\))*)\s*,?\s*(?:d[oa]s?)\s*$", re.I)
SUB_RE = re.compile(r"\bsubal[íi]neas?\s+(?P<list>[ivx]+\)(?:\s*(?:,|e|a|ou)\s*[ivx]+\))*)\s*,?\s*(?:d[oa]s?)\s*$", re.I)
POST_RE = re.compile(r"\s*,?\s*(?:n\.\s*[º°o]\s*(?P<n>\d+)(?:\.\s*º)?)?\s*(?:,?\s*al[íi]nea\s+(?P<l>[a-z]{1,2})\))?", re.I)


def fold(s):
    return "".join(c for c in unicodedata.normalize("NFD", s) if unicodedata.category(c) != "Mn").lower()


def norm_label(s):
    m = re.match(r"(\d+)(?:\.\s*[º°o])?(?:-([A-Z]{1,2}))?", s.strip())
    return str(int(m.group(1))) + ("-" + m.group(2) if m.group(2) else "") if m else None


def split_list(lst, item):
    """'2.º, 5.º-A e 7.º a 9.º' -> (['2','5-A','7','9'], [('7','9')])"""
    items, ranges = [], []
    toks = re.split(r"\s*(,|\bou\b(?!\))|\be\b(?!\))|\ba\b(?!\)))\s*", lst)
    prev, pending_range = None, False
    for t in toks:
        if t in (",", "e", "ou"):
            pending_range = False
            continue
        if t == "a":
            pending_range = True
            continue
        t = re.sub(r"^(?:o|os)\s+", "", t.strip())
        v = item(t)
        if v is None:
            continue
        if pending_range and prev is not None:
            ranges.append((prev, v))
        items.append(v)
        prev, pending_range = v, False
    return items, ranges


@dataclass
class Cite:
    start: int
    end: int
    labels: list
    subs: list = field(default_factory=list)  # (label, sub|None)
    ranges: list = field(default_factory=list)
    instrument: str = ""


INSTR = re.compile(
    r"\s*,?\s*(?:,\s*)?(?P<p>(?:d[oa]s?|n[oa]s?|ao|à)\s+(?:(?:presente|mesm[oa]|referid[oa]|citad[oa])\s+)?"
    r"(?:C[óo]digo|Lei|Decreto|Portaria|Regulamento|Estatuto|Regime|Constitui[çc][ãa]o|diploma|lei|decreto|regulamento|"
    r"Tabela|Resolu[çc][ãa]o|Despacho|Conven[çc][ãa]o|Diretiva|Directiva|Tratado|anexo|[A-Z]{2,}[A-Za-z0-9]*\b)[^;:\n]{0,220})")


def parse_cites(text):
    out = []
    for m in ART_RE.finditer(text):
        labels, ranges = split_list(m.group("list"), norm_label)
        if not labels:
            continue
        c = Cite(m.start(), m.end(), labels, ranges=ranges)
        before = text[max(0, m.start() - 200): m.start()]
        nums, lets, subl = [], [], []
        mn = NUM_RE.search(before)
        if mn:
            nums, _ = split_list(mn.group("list"), lambda t: (re.match(r"\d+", t) or [None])[0])
            before2 = before[: mn.start()]
            ml = LET_RE.search(before2)
            if ml:
                lets, _ = split_list(ml.group("list"), lambda t: t.rstrip(")") if re.fullmatch(r"[a-z]{1,2}\)", t) else None)
                ms = SUB_RE.search(before2[: ml.start()])
                if ms:
                    subl, _ = split_list(ms.group("list"), lambda t: t.rstrip(")") if re.fullmatch(r"[ivx]+\)", t) else None)
        else:
            ml = LET_RE.search(before)
            if ml:
                lets, _ = split_list(ml.group("list"), lambda t: t.rstrip(")") if re.fullmatch(r"[a-z]{1,2}\)", t) else None)
        end = m.end()
        if not nums and not lets:
            pm = POST_RE.match(text, end)
            if pm and (pm.group("n") or pm.group("l")):
                nums = [pm.group("n")] if pm.group("n") else []
                lets = [pm.group("l")] if pm.group("l") else []
                end = pm.end()
        if len(labels) == 1 and (nums or lets):
            L = labels[0]
            if nums and lets:
                c.subs = [(L, f"n{nums[0]}/{l}/{s}") for l in lets for s in subl] if subl else [(L, f"n{n}/{l}") for n in nums for l in lets]
            elif nums:
                c.subs = [(L, f"n{n}") for n in nums]
            else:
                c.subs = [(L, f"{l}") for l in lets]
        else:
            c.subs = [(L, None) for L in labels]
        mi = INSTR.match(text, end)
        if mi:
            c.instrument = mi.group("p")
        c.end = end
        out.append(c)
    return out


# ---------- instruments ----------
KIND_WORDS = [
    (r"Decreto[- ]Lei", "DL"), (r"Lei Org[âa]nica", "LO"), (r"Lei Constitucional", "LC"), (r"Lei", "Lei"),
    (r"Decreto Regulamentar Regional", "DRR"), (r"Decreto Legislativo Regional", "DLR"), (r"Decreto Regulamentar", "DR"),
    (r"Decreto Regional", "DRg"), (r"Decreto", "Decreto"), (r"Portaria", "Portaria"),
    (r"Resolu[çc][ãa]o do Conselho de Ministros", "RCM"), (r"Resolu[çc][ãa]o da Assembleia da Rep[úu]blica", "RAR"),
    (r"Despacho Normativo", "DN"),
]
ACT_RE = re.compile(
    r"\b(?P<kind>" + "|".join(k for k, _ in KIND_WORDS) + r")\s+n\.\s*[º°o]\s*(?P<num>\d+(?:-[A-Za-z]{1,2})?)"
    r"(?:\s*/\s*(?P<yy>\d{2,4})(?:\s*/\s*(?P<reg>[AM])\b)?"
    r"(?:\s*,\s*de\s+\d{1,2}(?:\.º)?\s+de\s+[a-zç]+(?:\s+de\s+(?P<y4>\d{4}))?)?"
    # old acts numbered without a year: "Decreto-Lei n.º 47344, de 25 de Novembro de 1966"
    r"|\s*,\s*de\s+\d{1,2}(?:\.º)?\s+de\s+[a-zç]+\s+de\s+(?P<y4b>\d{4}))", re.I)


def act_key(m):
    kind = next(v for k, v in KIND_WORDS if re.fullmatch(k, m.group("kind"), re.I))
    num = m.group("num").upper()
    if m.group("y4b"):
        return f"{kind} {num}/{m.group('y4b')}"
    yy = int(m.group("yy"))
    if m.group("y4"):
        yr = int(m.group("y4"))
    elif yy < 100:
        yr = yy + (1900 if yy > 30 else 2000)
    else:
        yr = yy
    return f"{kind} {num}/{yr}" + (f"/{m.group('reg').upper()}" if m.group("reg") else "")


def acts_in(text):
    return [(m.start(), m.end(), act_key(m)) for m in ACT_RE.finditer(text)]
