"""Derive revocation/amendment status for the non-consolidated acts (acts.source = 'dump').

The dump gives each act's text as published. What later acts did to it has to be read from those later
acts. Every article of every act (consolidated or not) is scanned for explicit clauses:

  revocation   "É revogado o Decreto-Lei n.º X" / "São revogados: a) os artigos 3.º e 4.º da Lei n.º Y ..."
  amendment    "O artigo 5.º do Decreto-Lei n.º X passa a ter a seguinte redação"

Only clauses outside «…» count (quoted text belongs to the act being amended). Only non-consolidated
targets are updated: the consolidated texts already carry DRE's official status. A clause applies only if
the revoking act is later than the target and published by the snapshot date.

Effects on data/dre.sqlite3:
  frags.revoked = 1, frags.amended_by = 'Revogado pelo/a <key> art. <n>'   (article or whole act revoked)
  frags.amended_by = 'Alterado pelo/a <key> art. <n>'                       (text here is the original, now stale)
  acts.revoked_by  = '<key> art. <n>'                                       (whole act revoked)
"""
import re
import sqlite3
import sys

sys.path.insert(0, "tools")
from cites import acts_in, parse_cites  # noqa: E402

SNAP = "2026-12-09"
REVOKE = re.compile(r"(?:é|são|ficam?|considera(?:m)?-se)\s+(?:expressamente\s+|igualmente\s+|ainda\s+)?revogad[oa]s?|\brevoga(?:m)?-se\b|\brevoga\s+(?:o|a|os|as)\b", re.I)
AMEND = re.compile(r"passa(?:m)?\s+a\s+ter\s+a\s+seguinte\s+reda[çc][ãa]o", re.I)
# an act cite that only qualifies another ("na redação dada pela Lei X", "alterado pelo DL Y") is not itself revoked
QUALIFIER = re.compile(r"(?:reda[çc][ãa]o\s+(?:dada|que\s+lhe\s+foi\s+dada)|alterad[oa]s?|aprovad[oa]s?|republicad[oa]s?|modificad[oa]s?|"
                       r"retificad[oa]s?|rectificad[oa]s?|regulamentad[oa]s?|previst[oa]s?|criad[oa]s?|nos\s+termos)\s+(?:pel[oa]s?|n[oa]s?|d[oa]s?)?\s*"
                       r"(?:(?:Leis?|Decretos?-Leis?|Decretos?|Portarias?|Resolu[çc][õo]es|n\.os?)\s*[^;]{0,120}?)?$", re.I)


PARTIAL = re.compile(r"(?:\bbases?|n\.\s*os?|n\.\s*º|al[íi]neas?|cap[íi]tulos?|sec[çc][õo]es|sec[çc][ãa]o|subsec[çc][ãa]o|\bpartes?|t[íi]tulos?|anexos?|"
                     r"quadros?|mapas?|tabelas?|§|artigos?|disposi[çc][õo]es|normas?|preceitos?|verbas?|cl[áa]usulas?|regras?|pontos?|"
                     r"itens?|\bpar[áa]grafos?|corpo)\b[^;)]{0,55}?\b(?:d[oa]s?|n[oa]s?|a[oa]s?)\s*$", re.I)


RANK = {"LC": 0, "Lei": 1, "LO": 1, "DL": 1, "DLR": 1, "DR": 2, "DRR": 2, "Decreto": 2, "DRg": 2,
        "Portaria": 3, "RCM": 3, "DN": 3, "RAR": 3}


def can_revoke(src_key, tgt_key):
    """A norm can only be revoked by one of equal or higher rank, and a regional act (…/A, …/M) only reaches
    acts of its own region."""
    if not src_key:
        return False
    rs, rt = RANK.get(src_key.split(" ")[0], 4), RANK.get(tgt_key.split(" ")[0], 4)
    reg = lambda k: k.rsplit("/", 1)[1] if re.search(r"/[AM]$", k) else ""
    return rs <= rt and (not reg(src_key) or reg(src_key) == reg(tgt_key))


def mask_quoted(t):
    out, depth = [], 0
    for ch in t:
        if ch == "«":
            depth += 1
            out.append(" ")
        elif ch == "»":
            depth = max(depth - 1, 0)
            out.append(" ")
        else:
            out.append(" " if depth else ch)
    return "".join(out)


def clause_spans(text, rx):
    """From each match to the end of its sentence list: up to the next '. ' followed by a number/capital or end."""
    for m in rx.finditer(text):
        end = re.search(r"\.\s*(?:\n|$)|\n\d+\s*[-–]\s", text[m.end():])
        yield m.start(), m.end() + (end.start() if end else len(text) - m.end())


def main():
    db = sqlite3.connect("data/dre.sqlite3")
    cols = [r[1] for r in db.execute("pragma table_info(acts)")]
    if "revoked_by" not in cols:
        db.execute("alter table acts add column revoked_by text")
    db.execute("update acts set revoked_by=null where source='dump'")
    db.execute("update frags set revoked=0, amended_by='' where act_id in (select id from acts where source='dump')")
    meta = {k: (i, d, s) for i, k, d, s in db.execute("select id, key, latest_vigor, source from acts where key is not null")}
    date_of = {i: (d or "") for i, d in db.execute("select id, coalesce(latest_vigor, ano || '-01-01') from acts")}
    # earliest date of the revoking act: publication for dump acts; first article vigor for consolidated ones
    pub = dict(db.execute("select a.id, min(f.vigor) from frags f join acts a on a.id=f.act_id where f.vigor > '1900-01-02' group by a.id"))
    act_rev, art_rev, art_amd = {}, {}, {}
    n = 0
    for aid, akey, label, epi, text in db.execute("""select f.act_id, a.key, f.label, f.epigraph, f.text from frags f join acts a on a.id=f.act_id
                                                   where f.kind in ('Artigo','Texto') and f.revoked=0 and (f.text like '%revoga%' or f.text like '%seguinte reda%')"""):
        src_date = pub.get(aid) or date_of.get(aid, "")
        if not src_date or src_date > SNAP:
            continue
        masked = mask_quoted(text)
        who = f"{akey or 'acto ' + str(aid)} art. {label or '?'}"
        for rx, kind in ((REVOKE, "rev"), (AMEND, "amd")):
            for s, e in clause_spans(masked, rx):
                # amendments name their target before the verb ("O artigo 5.º do DL X passa a ter…")
                lo = s if kind == "rev" else max(0, masked.rfind("\n", 0, s) + 1)
                seg = masked[lo:e]
                covered = []
                for c in parse_cites(seg):
                    tgt = acts_in(c.instrument or "")
                    if not tgt or c.instrument.lstrip(" ,").lower().startswith(("do presente", "da presente", "deste", "desta")):
                        continue
                    tkey = tgt[0][2]
                    covered.append((c.start, c.end + (c.instrument and len(c.instrument) or 0)))
                    if tkey not in meta or meta[tkey][2] != "dump":
                        continue
                    tid = meta[tkey][0]
                    if date_of.get(tid, "") >= src_date or tkey == akey or not can_revoke(akey, tkey):
                        continue
                    for lab in c.labels:
                        (art_rev if kind == "rev" else art_amd).setdefault((tid, lab), who)
                if kind != "rev":
                    continue
                # bare act cites in a revocation clause: the whole act is revoked
                for st, en, tkey in acts_in(seg):
                    if any(a - 5 <= st <= b for a, b in covered) or QUALIFIER.search(seg[max(0, st - 140): st]):
                        continue
                    if PARTIAL.search(seg[max(0, st - 70): st]):
                        continue  # "a base VI da Lei n.º 2107", "o anexo II do DL X": only part of the act
                    if re.match(r"\s*,?\s*(?:de\s+\d+\s+de\s+\w+(?:\s+de\s+\d{4})?\s*,?\s*)?(?:na\s+(?:sua\s+)?reda|que\s+)", seg[en: en + 80]) and \
                            re.search(r"(?:artigos?|n\.os?|al[íi]neas?)\s+[^;]{0,60}$", seg[max(0, st - 80): st]):
                        continue
                    if tkey in meta and meta[tkey][2] == "dump" and tkey != akey and can_revoke(akey, tkey):
                        tid = meta[tkey][0]
                        if date_of.get(tid, "") < src_date:
                            act_rev.setdefault(tid, who)
        n += 1
    for tid, who in act_rev.items():
        db.execute("update acts set revoked_by=? where id=?", (who, tid))
        db.execute("update frags set revoked=1, amended_by=? where act_id=?", ("Revogado pelo/a " + who, tid))
    for (tid, lab), who in art_rev.items():
        db.execute("update frags set revoked=1, amended_by=? where act_id=? and label=? and kind='Artigo'", ("Revogado pelo/a " + who, tid, lab))
    for (tid, lab), who in art_amd.items():
        db.execute("update frags set amended_by=? where act_id=? and label=? and kind='Artigo' and revoked=0", ("Alterado pelo/a " + who, tid, lab))
    db.commit()
    print(f"clauses scanned in {n} articles; whole acts revoked {len(act_rev)}; articles revoked {len(art_rev)}; articles amended {len(art_amd)}")


if __name__ == "__main__":
    main()
