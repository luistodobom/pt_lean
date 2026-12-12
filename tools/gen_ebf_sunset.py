"""Generate the data block of Law/EBF/Sunset.lean from data/dre.sqlite3.

Structure (part, chapter, label, DRE vigor of the current wording, DRE revocations) is read from the
DB.  The cross-act facts (who added an article, who extended it, who revoked it outside the DRE
consolidation, own end dates) are curated below; every entry names the DB row it was read from.
The *rule* (EBF art. 3.º) lives in Lean, not here.
"""
import re, sqlite3, sys
db = sqlite3.connect('data/dre.sqlite3')
ROMAN = {'I':1,'II':2,'III':3,'IV':4,'V':5,'VI':6,'VII':7,'VIII':8,'IX':9,'X':10,'XI':11,'XII':12,'XIII':13}

def D(s):
    y, m, d = map(int, s.split('-')); return f"⟨{y}, {m}, {d}⟩"

# --- origin: entry into force of the act that added the article (São/É aditado ... ao EBF) ---------
# act -> entry into force (its own "Entrada em vigor" article, or Lei 74/98 art. 2.º n.º 2 five-day rule)
ADDED = {
  'Lei 64-A/2008 art. 99 (vigor 2009-01-01)': ('2009-01-01', ['70', '71']),
  'Lei 15/2010 art. 4 (vigor 2010-07-27)': ('2010-07-27', ['72']),
  'Lei 55-A/2010 art. 120 (vigor 2011-01-01)': ('2011-01-01', ['73', '74']),
  'Lei 64-B/2011 art. 145 (vigor 2012-01-01)': ('2012-01-01', ['32-A', '62-A', '66-A']),
  'DL 198/2012 art. 4 (art. 11: vigor 2013-01-01)': ('2013-01-01', ['66-B']),
  'Lei 83-C/2013 art. 208 (vigor 2014-01-01)': ('2014-01-01', ['66-C','66-D','66-E','66-F','66-G','66-H','66-I','66-J','66-K','66-L']),
  'DL 162/2014 art. 4': ('2014-11-05', ['41-A']),
  'Lei 82-B/2014 art. 218 (vigor 2015-01-01)': ('2015-01-01', ['62-B']),
  'Lei 82-E/2014 art. 6 (vigor 2015-01-01)': ('2015-01-01', ['20-A', '39-A']),
  'Lei 82-D/2014 art. 10 (5th day after 2014-12-31)': ('2015-01-05', ['44-A', '44-B', '59-A', '59-B', '59-C', '59-D']),
  'DL 7/2015 art. 3 (5th day after 2015-01-13)': ('2015-01-18', ['22-A']),
  'Lei 64/2015 art. 3 (5th day after 2015-07-01)': ('2015-07-06', ['36-A']),
  'Lei 7-A/2016 art. 171 (vigor 2016-03-31)': ('2016-03-31', ['32-B', '32-C', '32-D', '40-A']),
  'Lei 42/2016 art. 225 (vigor 2017-01-01)': ('2017-01-01', ['41-B', '43-A', '59-E']),
  'DL 22/2017 art. 4 (vigor 2017-02-23)': ('2017-02-23', ['59-F']),
  'Lei 110/2017 art. 3 (vigor 2018-01-01)': ('2018-01-01', ['59-G']),
  'Lei 114/2017 art. 264 (vigor 2018-01-01)': ('2018-01-01', ['19-A', '43-B', '43-C', '59-H', '59-I']),
  'Lei 71/2018 art. 292 (vigor 2019-01-01)': ('2019-01-01', ['59-J']),
  'Lei 24-D/2022 art. 251 (vigor 2023-01-01)': ('2023-01-01', ['19-B', '43-D']),
  'Lei 56/2023 art. 29 (vigor 2023-10-07)': ('2023-10-07', ['45-A', '71-A', '74-A']),
  'Lei 82/2023 art. 263 (vigor 2024-01-01)': ('2024-01-01', ['46-A', '58-A']),
  'Lei 31/2024 art. 5 (vigor 2024-06-29)': ('2024-06-29', ['24-A', '32-E']),
  'DL 97/2026 art. 9 (vigor 2026-05-25)': ('2026-05-25', ['45-B', '45-C']),
}
origin = {l: d for _, (d, ls) in ADDED.items() for l in ls}
REPUB = '2008-07-01'   # DL 108/2008 republication (renumbering) entered into force 2008-07-01

# --- extensions ("a vigência ... é prorrogada") -----------------------------------------------
# (source, entry into force of the extending provision, kind, arg, labels)
EXTS = [
  ('Lei 64-B/2011 art. 146 n.2', '2012-01-01', 'five', '2012-01-01',
   ['19','20','26','27','28','29','30','31','32','33','42','45','46','47','48','49','50','51','52','53','54','55','58','59','60','61','62','63','64','66']),
  ('Lei 43/2018 art. 2 n.1', '2018-08-10', 'dec31', 2019, ['28','51','52','53','54','63','64']),
  ('Lei 43/2018 art. 2 n.2', '2018-08-10', 'dec31', 2019, ['20','29','30','31']),
  ('Lei 43/2018 art. 2 n.3 + DL 92/2018 art. 33 n.1', '2018-08-10', 'day', '2018-11-14', ['51']),
  ('Lei 2/2020 art. 356 n.1', '2020-04-01', 'dec31', 2020, ['20','28','29','30','31','52','53','54','59','59-A','59-B','59-C','62-B','63','64','51']),
  ('Lei 21/2021 art. 2 n.1', '2021-04-21', 'dec31', 2025, ['28','29','30','31','32-B','32-C','52','53','54','55','59','63','64']),
  ('Lei 21/2021 art. 2 n.3', '2021-04-21', 'dec31', 2021, ['58']),
  ('Lei 84/2021 art. 3', '2022-01-01', 'dec31', 2026, ['70']),   # Lei 84/2021 art. 4: vigor 2022-01-01
  ('Lei 20/2023 art. 10 + art. 14 b)', '2023-05-18', 'five', '2022-01-01', ['58']),
  ('Lei 20/2023 art. 10 + art. 14 c)', '2023-05-18', 'five', '2023-01-01', ['62-A']),
  ('Lei 82/2023 art. 308 (Lei 21/2021 art. 2 n.2)', '2024-01-01', 'dec31', 2028, ['33']),
  ('Lei 82/2023 art. 319', '2024-01-01', 'dec31', 2024, ['19-A','59-D','59-G','59-H','59-J']),
  ('Lei 45-A/2024 art. 333 n.1', '2025-01-01', 'dec31', 2025, ['19-A','59-D','59-G','59-J']),
  ('Lei 73-A/2025 art. 74 (Lei 21/2021 art. 2 n.2)', '2026-01-01', 'dec31', 2033, ['33']),
  ('Lei 73-A/2025 art. 260 n.3', '2026-01-01', 'dec31', 2026,
   ['19-A','28','29','30','31','32-C','52','53','54','55','59','59-D','59-G','62','63','64']),
]
# --- express revocations in other acts that the DRE consolidation does NOT show ---------------
REVOKED = {
  '68': ('Lei 3-B/2010 art. 111', '2010-04-29'),
  '67': ('Lei 55-A/2010 art. 121', '2011-01-01'),
  '25': ('Lei 64-B/2011 art. 146 n.1', '2012-01-01'), '43': ('Lei 64-B/2011 art. 146 n.1', '2012-01-01'),
  '65': ('Lei 64-B/2011 art. 146 n.1', '2012-01-01'), '73': ('Lei 64-B/2011 art. 146 n.1', '2012-01-01'),
  '72': ('Lei 66-B/2012 art. 219', '2013-01-01'),
  '32': ('Lei 83-C/2013 art. 210', '2014-01-01'), '42': ('Lei 83-C/2013 art. 210', '2014-01-01'),
  '74': ('Lei 82-E/2014 art. 16 b)', '2015-01-01'),
  '48': ('Lei 7-A/2016 art. 215 n.1 g)', '2016-03-31'), '49': ('Lei 7-A/2016 art. 215 n.1 g)', '2016-03-31'),
  '59-F': ('DL 45/2018 art. 17 a)', '2018-06-20'),
  '26': ('Lei 43/2018 art. 4', '2018-08-10'),
  '47': ('Lei 43/2018 art. 4 + art. 5 n.2', '2019-01-01'), '50': ('Lei 43/2018 art. 4 + art. 5 n.2', '2019-01-01'),
}
# --- own term ("salvo quando disponham em contrário"): first day no longer covered ---------------
OWN = {
  '19-B': ('Lei 24-D/2022 art. 282 n.2: cessa a sua vigência em 31 de dezembro de 2026', '2027-01-01'),
  '24-A': ('EBF art. 24-A: constituídos ... até 31 de dezembro de 2029', '2030-01-01'),
  '36':   ('EBF art. 36 n.1: tributados em IRC, até 31 de dezembro de 2020', '2021-01-01'),
  '36-A': ('EBF art. 36-A n.1: tributados em IRC, até 31 de dezembro de 2033', '2034-01-01'),
  '45-C': ('EBF art. 45-C n.1-2: auferidos até 31 de dezembro de 2029', '2030-01-01'),
  '69':   ('EBF art. 69 n.6: vigora para os imóveis adquiridos ou concluídos até 31 de dezembro de 2016', '2017-01-01'),
  '74-A': ('EBF art. 74-A n.2: rendimentos prediais obtidos até 31 de dezembro de 2029', '2030-01-01'),
}

rows = db.execute("""select label, path, vigor, revoked, amended_by from frags where act_id=846 and ctx='anexo'
                     and kind='Artigo' and (path like '%Parte II >%' or path like '%Parte III >%') order by ord""").fetchall()
out = []
for label, path, vigor, rev, am in rows:
    part = 'II' if '> Parte II >' in path else 'III'
    m = re.search(r'Capítulo ([IVX]+) >', path); ch = ROMAN[m.group(1)] if m else 0
    am = am or ''
    if rev:
        current = 'none'; revoked = f"some {D(vigor)}"; rsrc = 'DRE consolidation'
    else:
        if vigor == '1900-01-01':
            ma = re.search(r'Aditado.*em vigor a partir de (\d{4}-\d\d-\d\d)', am)
            current = f"some {D(ma.group(1))}" if ma else 'none'
        else:
            current = f"some {D(vigor)}"
        revoked = f"some {D(REVOKED[label][1])}" if label in REVOKED else 'none'
    org = f".exact {D(origin[label])}" if label in origin else f".atMost {D(REPUB)}"
    own = f"some {D(OWN[label][1])}" if label in OWN else 'none'
    exts = []
    for src, en, kind, arg, ls in EXTS:
        if label in ls:
            if kind == 'dec31': exts.append(f'.untilDec31 "{src}" {D(en)} {arg}')
            elif kind == 'five': exts.append(f'.fiveYears "{src}" {D(en)} {D(arg)}')
            else: exts.append(f'.untilDay "{src}" {D(en)} {D(arg)}')
    out.append(f'  {{ label := "{label}", part := .{part}, chapter := {ch}, current := {current}, origin := {org},\n'
               f'    ownEnd := {own}, revokedOn := {revoked},\n    exts := [{", ".join(exts)}] }}')
block = "def articles : List Article := [\n" + ",\n".join(out) + "]\n"
if len(sys.argv) > 1:
    p = sys.argv[1]; s = open(p).read()
    a, b = s.index('-- BEGIN GENERATED\n'), s.index('-- END GENERATED')
    open(p, 'w').write(s[:a] + '-- BEGIN GENERATED\n' + block + s[b:])
else:
    print(block)
print(len(rows), 'articles', file=sys.stderr)
