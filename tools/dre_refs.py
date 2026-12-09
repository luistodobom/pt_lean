"""Resolve cross-references in DRE consolidated articles -> data/dre.sqlite3 table refs.

refs(act_id, ctx, label, n, tgt_key, tgt_label, tgt_sub, how, snippet)
  how: 'amending' (the citing clause amends/adds/revokes: not a substantive reference),
       'act' (explicit act citation), 'name' (code name / abbreviation), 'self' (presente diploma),
       'internal' (no instrument: same act and context)
Only references from in-force articles are kept. Clauses that mention a former wording or
revocation ("na redação anterior", "revogado") are marked how='historical' and are not findings.
"""
import re, sqlite3, sys
sys.path.insert(0, "tools")
from cites import acts_in, parse_cites, ACT_RE, act_key, fold

db = sqlite3.connect("data/dre.sqlite3")
keys = {k for (k,) in db.execute("select key from acts where key is not null")}

# code names -> key, from DRE's own approving articles:
#   "É aprovado o Código X, anexo ao presente decreto-lei" / "republicado em anexo"
alias = {}
APPROVES = re.compile(r"(?:aprovad[oa]s?|aprova)\s*,?\s*(?:em\s+anexo[^,]*?,\s*(?:que[^,]*,\s*)?)?(?:o|a|os|as)\s+(?:nov[oa]s?\s+)?((?:C[óo]digo|Estatuto|Regime|Regulamento|Lei\s+Geral|Tabela)[^,;:«»()\n]{3,140}?)\s*(?:,|\(|que\s|anexo|em\s+anexo|$)", re.I)
APPROVES3 = re.compile(r"^\s*(?:O|A)\s+((?:C[óo]digo|Estatuto|Regime|Regulamento|Lei\s+Geral)[^,;:«»()\n]{3,140}?)\s*,\s*aprovad[oa][^;]{0,200}?,\s*(?:é|são)\s+revist", re.I)
APPROVES2 = re.compile(r"((?:C[óo]digo|Estatuto|Regime|Regulamento|Lei\s+Geral|Tabela)[^,;:«»()\n]{3,140}?)\s*,?\s*(?:que\s+se\s+publica|publicad[oa])\s+em\s+anexo", re.I)
AMENDING_ART = re.compile(r"passa(?:m)?\s+a\s+ter\s+a\s+seguinte\s+reda|proced\w*\s+[àa]\s+\S+\s+altera[çc][ãa]o|\baltera\s+o\s+Decreto|\baltera\s+a\s+Lei|(?:é|são)\s+aditad", re.I)
cand = {}
for key, text, rev, ano in db.execute("""select a.key, f.text, f.revoked, a.ano from frags f join acts a on a.id=f.act_id
                               where a.key is not null and a.tipo in ('lei','decreto-lei','lei-organica','lei-constitucional','decreto-legislativo-regional','decreto') and f.kind='Artigo' and f.ctx in ('decreto','corpo') and f.label in ('1','2','único')"""):
    for rx in (APPROVES, APPROVES2, APPROVES3):
        for m in rx.finditer(text):
            name = fold(re.sub(r"\s+", " ", m.group(1))).strip(" .")
            own = re.search(r"anexo|presente\s+(?:decreto|lei|diploma)|faz(?:em)?\s+parte", text[max(0, m.start() - 60): m.end() + 160], re.I)
            if own and 10 < len(name) < 140:
                cand.setdefault(name, []).append((not rev, ano, key, not AMENDING_ART.search(text)))
# "<act cite>, de <date>, que aprova o Código X" anywhere in the corpus: the cited act approves X.
# Votes across all texts; this outranks the approving-article guess, which amending acts can mislead.
from collections import Counter
THAT = re.compile(r"^\s*(?:,\s*)?(?:(?:alterad|republicad)[^,;]{0,300}?,\s*)?que\s+(?:aprova|aprovou|estabelece|institui)\s+(?:o|a)\s+(?:nov[oa]\s+)?((?:C[óo]digo|Estatuto|Regime|Regulamento|Lei\s+Geral)[^,;:«»()\n]{3,140}?)\s*(?:,|\.|;|\(|$|\se\s)", re.I)
votes = {}
for (text,) in db.execute("select text from frags where kind='Artigo' and (text like '%que aprova%' or text like '%que aprovou%')"):
    for st, en, k in acts_in(text):
        m = THAT.match(text[en: en + 400])
        # "..., alterado pela Lei n.º Y, que aprova X": Y is an amendment in a chain, not the approving act
        if re.search(r"(?:alterad|republicad|modificad|retificad|rectificad)[oa]s?\s+(?:pel[oa]s?|e\s+republicad[oa]\s+pel[oa])[^;]{0,300}$", text[max(0, st - 320): st], re.I):
            continue
        if m and k in keys:
            name = fold(re.sub(r"\s+", " ", m.group(1))).strip(" .")
            if 10 < len(name) < 140:
                votes.setdefault(name, Counter())[k] += 1
cand = {n: [c for c in cs if c[3]] for n, cs in cand.items()}
# several acts approve the "same" code (e.g. Código do Trabalho 2003 and 2009): the current one is the
# latest whose approving article is not revoked
for name, cs in cand.items():
    if cs:
        alias[name] = max(cs)[2]
for name, vc in votes.items():
    k, n = vc.most_common(1)[0]
    # the act's own approving article (latest, not revoked) wins; votes only fill names nobody approves
    if name not in alias and (n >= 2 or len(vc) == 1):
        alias[name] = k
FIXED = {"lei geral tributaria": "DL 398/1998", "codigo do imposto sobre o rendimento das pessoas singulares": "Lei 82-E/2014",
         "codigo do imposto sobre o rendimento das pessoas coletivas": "Lei 2/2014", "codigo do imposto sobre o rendimento das pessoas colectivas": "Lei 2/2014",
         "estatuto dos beneficios fiscais": "DL 215/1989", "codigo do imposto sobre o valor acrescentado": "DL 102/2008",
         "codigo de procedimento e de processo tributario": "DL 433/1999", "regime geral das infracoes tributarias": "Lei 15/2001",
         "codigo do imposto do selo": "Lei 150/1999", "codigo do imposto municipal sobre imoveis": "DL 287/2003",
         "codigo do imposto municipal sobre as transmissoes onerosas de imoveis": "DL 287/2003"}
for k, v in FIXED.items():
    if v in keys:
        alias[k] = v
for ab, full in (("cirs", "codigo do imposto sobre o rendimento das pessoas singulares"), ("codigo do irs", "codigo do imposto sobre o rendimento das pessoas singulares"),
                 ("circ", "codigo do imposto sobre o rendimento das pessoas coletivas"), ("codigo do irc", "codigo do imposto sobre o rendimento das pessoas coletivas"),
                 ("civa", "codigo do imposto sobre o valor acrescentado"), ("codigo do iva", "codigo do imposto sobre o valor acrescentado"),
                 ("ebf", "estatuto dos beneficios fiscais"), ("lgt", "lei geral tributaria"), ("cppt", "codigo de procedimento e de processo tributario"),
                 ("rgit", "regime geral das infracoes tributarias"), ("cimi", "codigo do imposto municipal sobre imoveis")):
    if full in alias:
        alias[ab] = alias[full]
ALIASES = sorted(alias, key=len, reverse=True)
# codes cited by the act that first approved them, consolidated by DRE under a later act
ORIGIN = {"DL 442-A/1988": "Lei 82-E/2014", "DL 442-B/1988": "Lei 2/2014", "DL 394-B/1984": "DL 102/2008"}
AMEND = re.compile(r"passa(?:m)?\s+a\s+ter\s+a\s+seguinte\s+reda[çc][ãa]o|(?:é|são)\s+aditad|(?:é|são)\s+revogad|revoga(?:m)?-se|(?:é|são)\s+republicad|(?:é|são)\s+alterad[oa]s?\s+(?:o|os|a|as)\s+", re.I)
HIST = re.compile(r"reda[çc][ãa]o\s+(?:anterior|origin[áa]ria|original|inicial|dada\s+pel[oa]|que\s+lhe\s+foi\s+dada|em\s+vigor\s+(?:antes|at[ée]))|revogad|na\s+vers[ãa]o\s+(?:anterior|original)|transit[óo]ri|\baté\s+à\s+entrada\s+em\s+vigor|vigente\s+(?:à|na)\s+data", re.I)
SELF = re.compile(r"^\s*,?\s*(?:d[oa]s?|n[oa]s?|a[oa]|à)\s+(?:presente|deste|desta)\s+(diploma|lei|decreto|decreto-lei|portaria|regulamento|c[óo]digo|estatuto|regime|anexo|resolu)", re.I)


def mask_quoted(t):
    """Blank out «…» spans (nested-safe, unbalanced tail too), keeping offsets."""
    out, depth = [], 0
    for ch in t:
        if ch == "«":
            depth += 1
            out.append(" ")
        elif ch == "»" and depth:
            depth -= 1
            out.append(" ")
        else:
            out.append(" " if depth else ch)
    return "".join(out)


SAME = re.compile(r"^\s*,?\s*(?:d[oa]s?|n[oa]s?|a[oa]|à)\s+(?:mesm[oa]|referid[oa]|citad[oa]|aludid[oa])\s|^\s*,?\s*(?:desse|dessa|daquele|daquela|deste\s+[uú]ltimo|desta\s+[uú]ltima)\b", re.I)
OTHER_INSTR = re.compile(r"\b(?:C[óo]digo|Lei\s+n\.|Decreto|Portaria|Estatuto|Regime|Regulamento|Constitui[çc][ãa]o|Diretiva|Regulamento)\b|\b(?:CIRS|CIRC|CIVA|EBF|LGT|CPPT|RGIT)\b")
# any "do/da/dos/das/no/na <word>" right after a citation that is not "do presente artigo"/"deste artigo"
OTHER = re.compile(r"^\s*,?\s*(?:e\s+seguintes\s+)?(?:(?:d[oa]s?|n[oa]s?)\s+(?!presente\s+artigo|n\.|n\.º|alínea|artigo)(\w)|desse|dessa|daquele|daquela)", re.I)
ART_SELF = re.compile(r"^\s*,?\s*(?:d[oa]s?|n[oa]s?)\s+(?:presente\s+artigo|mesmo\s+artigo)|^\s*deste\s+artigo", re.I)


def resolve(instr, own_key, own_ctx, after=""):
    if not instr:
        if OTHER.match(after) and not ART_SELF.match(after):
            return None, "unknown"
        return own_key, "internal"
    if SELF.match(instr):
        return own_key, "self"
    m = ACT_RE.search(instr)
    fi = fold(re.sub(r"^\s*,?\s*(?:d[oa]s?|n[oa]s?|a[oa]|à)\s+", "", instr))
    for a in ALIASES:
        if fi.startswith(a) and (len(fi) == len(a) or not fi[len(a)].isalnum()):
            if m and m.start() < 120 and re.search(r"aprovad", instr[: m.start()], re.I):
                return act_key(m), "name"
            return alias[a], "name"
    if m and m.start() < 12:
        return act_key(m), "act"
    return None, "unresolved"


def main():
    db.executescript("drop table if exists refs; create table refs(act_id int, ctx text, label text, n int, tgt_key text, tgt_label text, tgt_sub text, how text, snippet text);")
    rows = []
    for aid, key, ctx, label, text, epi in db.execute("""select f.act_id, a.key, f.ctx, f.label, f.text, f.epigraph from frags f join acts a on a.id=f.act_id
                                                   where f.kind='Artigo' and (f.revoked=0 or f.vigor>'2026-12-09') and a.key is not null"""):
        n = 0
        masked = mask_quoted(text)
        cs = parse_cites(masked)
        # a citation without instrument, followed closely by one with an instrument, shares it
        for i in range(len(cs) - 2, -1, -1):
            if not cs[i].instrument and cs[i + 1].instrument and cs[i + 1].start - cs[i].end < 80 \
                    and re.fullmatch(r"[\s,;]*(?:e|ou|bem\s+como|e\s+n[oa]s?|n[oa]s?|e\s+d[oa]s?|d[oa]s?)?[\s,]*(?:(?:d[oa]s?\s+)?(?:al[íi]neas?\s+[a-z]\)[^a]*?\s+)?(?:n\.\s*[º°o]s?\s+[\d\s,e.º]+\s+)?d?[oa]?s?\s*)?",
                                     masked[cs[i].end: cs[i + 1].start]):
                cs[i].instrument = cs[i + 1].instrument
                cs[i].inherited = True
        last = None
        revoking = AMEND.search(masked) is not None or re.match(r"(Norma\s+revogat|Altera|Aditamento|Republica|Revoga)", epi or "", re.I)
        for c in cs:
            after = masked[c.end: c.end + 60]
            if c.instrument and SAME.match(c.instrument) and re.search(r"^\W*\w+\s+\w+\s+(?:Regulamento|Diretiva|Directiva|Decis[ãa]o|Conven[çc][ãa]o|Tratado|Acordo|Protocolo)\b", c.instrument):
                continue
            if c.instrument and SAME.match(c.instrument) and last:
                tk, how = last
            else:
                tk, how = resolve(c.instrument, key, ctx, after)
            if not tk:
                continue
            if how in ("act", "name", "self"):
                last = (tk, how)
            if how == "internal":
                # another instrument named earlier in the same sentence: the citation may belong to it
                ends = [x for x in (masked.find(". ", c.end), masked.find("\n", c.end), masked.find(";", c.end)) if x != -1]
                sent = masked[max(masked.rfind(". ", 0, c.start), masked.rfind("\n", 0, c.start), 0): min(ends) if ends else len(masked)]
                s2 = re.sub(r"\b(?:presente|deste|desta)\s+\w+", "", sent)
                others = False
                for mo in OTHER_INSTR.finditer(s2):
                    k2, h2 = resolve(s2[max(0, mo.start() - 4):], key, ctx)
                    if k2 != key:
                        others = True
                        break
                if others:
                    how = "ambiguous"
            elif how == "unknown" or (c.instrument and SAME.match(c.instrument) and not last):
                continue
            tk = ORIGIN.get(tk, tk)
            ctxwin = text[max(0, c.start - 160): c.end + 160]
            if HIST.search(ctxwin):
                how = "historical"
            if revoking:
                how = "amending"
            for L_, sub in c.subs:
                n += 1
                rows.append((aid, ctx, label, n, tk, L_, sub or "", how + ("+inh" if getattr(c, "inherited", False) and how in ("act", "name") else ""), text[max(0, c.start - 80): c.end + 80].replace("\n", " ")))
    db.executemany("insert into refs values (?,?,?,?,?,?,?,?,?)", rows)
    db.execute("create index refs_tgt on refs(tgt_key, tgt_label)")
    db.commit()
    print("aliases", len(alias), "refs", len(rows))
    for r in db.execute("select how, count(*), sum(tgt_key in (select key from acts)) from refs group by how"):
        print(" ", r)


if __name__ == "__main__":
    main()
