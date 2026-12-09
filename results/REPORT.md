# Portuguese consolidated legislation: Lean formalization and issue search

Source: only the official DRE consolidated legislation (diariodarepublica.pt), fetched with `tools/dre_api.py`.
Snapshot date: 2026-12-09.

## What is formalized

| | |
|---|---|
| Consolidated diplomas in DRE's sitemap | 6,117 |
| Fetched | 6,065. The other 52 are listed by DRE but return "not published". |
| Diplomas with article structure, formalized in Lean | 4,904 |
| Articles (current version) | 185,174 (36,377 revoked, 360 changed by amendments not yet in force) |
| Cross-references resolved | 135,342 |
| Generated Lean | 82 act modules (≈199k lines) and 298 finding modules |
| Kernel-checked findings | **5,241** theorems, all `by decide +kernel`, with no `sorry` and no extra axioms |

The DRE fetch takes 17 diplomas as of 2026-12-09. Amendments scheduled after that date are kept as
`scheduled`. Revocations that are already published but take effect later are kept as `toBeRevoked`.

Each finding is a Lean theorem about the formalized acts. For example, `citesRevoked src ctx art tgt ref` means:
the source article is in force, it contains that reference, and the cited article is revoked in the target act.
The kernel proves that each finding follows from the formal model. **It does not prove the model was extracted
correctly from the Portuguese text.** For that, each category was sampled by hand; see "precision" below.

## Findings

| Kind | Count | Meaning | Precision (hand sample) |
|---|---|---|---|
| DeadRef | 2,678 | In-force article cites an article DRE marks as revoked | ~13/14 real |
| WillBreak | 55 | In-force article cites an article whose published revocation takes effect later | real (mostly DL 74/2006, 2027-01-04) |
| StaleCodeRef | 66 | Cites a code by name using numbering from the earlier code it replaced (e.g. old CPC arts. 1200–1504) | 14/14 real |
| MissingRef | 51 | Cites an article that does not exist in the named act | ~½ real: candidates only |
| Obsolete | 1,342 | In-force text with escudos/contos, an abolished tax (Sisa, contribuição autárquica, imposto profissional…) or an abolished body (DGCI, DGAIEC) | real as wording; legal effect varies |
| Spent | 1,019 | Short in-force provision whose only operative time limits have all passed | mostly real (budget-year rules) |
| RepeatedWord | 17 | "do do", "no no", "O O", "que que"… | real |
| EbfSunset | 13 | EBF benefit past the 5-year sunset of EBF art. 3.º | see below |

Within the tax codes and tax acts: 67 DeadRef, 5 StaleCodeRef, 581 Obsolete, 89 Spent and 13 EbfSunset.
Missing references inside a single act were dropped as unreliable. Sampling showed tariff tables, land-registry
numbers and regional adaptations of national acts being read as article cites.

## Tax: verified one by one against the DRE records

**Benefit conditions pointing at revoked rules**

- **EBF art. 43** (interior-region benefits) defines "relações especiais" by reference to **CIRC art. 58**.
  That article is "(Revogado.)"; special relations are now in CIRC art. 63. The anti-abuse condition of the
  benefit points to nothing.
- **EBF art. 27** (capital gains of non-residents) defines "relação de domínio" by reference to **RGICSF art. 13**,
  which DRE marks as revoked.
- **EBF arts. 44 and 50, and CIMI art. 10** make IMI exemptions depend on a municipal decision "nos termos do n.º 2 do
  artigo 12.º da Lei n.º 2/2007". That is the old Local Finance Law, revoked by Lei 73/2013 (art. 91.º) from 2014.
- **EBF art. 45** cites DL 118/2013 art. 30 and DL 53/2014 art. 6, both revoked (2020 and 2019).
- **EBF art. 46** defines "emigrantes" by DL 323/95 art. 3, revoked by DL 169/2006.
- **EBF art. 36** (n.º 10) cites the EBF's own arts. 33 and 34, revoked by Lei 64-B/2011.

**Reporting and enforcement rules pointing at revoked rules**

- **LGT art. 63.º-B** (lifting bank secrecy) defines "outras entidades financeiras" three times by
  **Lei 25/2008 art. 3**, revoked by Lei 83/2017 (the new AML law).
- **CIRS art. 101 and CIRC art. 94** (withholding) cite DL 163/94 art. 5 n.º 1, revoked by DL 109-H/2021.
- **CIRS art. 12** cites Estatuto da Aposentação art. 127, revoked by DL 503/99.
- **CIVA arts. 78 and 78-A** (VAT bad-debt relief) cite the SIREVE agreement in DL 178/2012 art. 12, revoked by
  Lei 8/2018. The relief is conditioned on a procedure that no longer exists.
- **Código Contributivo art. 91-B** cites Lei 12-A/2008 art. 10, revoked by Lei 35/2014.
- **CIRC decree art. 7** cites DL 36-A/2011 art. 2 n.º 1 c), revoked by DL 98/2015.
- **CIMI decree art. 17** (transitional rent regime) cites NRAU arts. 38–41, revoked by Lei 31/2012.
- **CIMI annex art. 52** cites CIRC art. 96.º-A and CIRS art. 105.º-A (the IES annex). Neither article exists
  in the current codes.

**EBF art. 3.º five-year sunset** (details in `results/ebf_sunset.md`)

- Six benefits were extended by the 2026 Budget (Lei 73-A/2025 art. 260.º n.º 3) only to **31-12-2026**:
  arts. 19-A, 52, 53, 54, 55 and 63.
- Seven benefits are shown as in force although no extension was found in any consolidated law or in the 2026
  Budget: **arts. 20, 20-A, 43-A, 44-A, 44-B, 51 and 58**.
  - This is legal uncertainty, not a proven lapse. Whether an amendment restarts the clock is unsettled, and
    non-consolidated budget laws (e.g. Lei 42/2016) have not been searched yet.

## Largest clusters elsewhere

- Most-cited revoked targets:
  - Lei 12-A/2008 (public employment), 293 cites;
  - Lei 2/2007 (old local finance law), 133;
  - Lei 67/1998 (old data-protection law), 110;
  - DL 144/2008, 73;
  - DL 172/2006, 63.
- **WillBreak**: 44 in-force articles in other acts cite DL 74/2006 articles that DL 214/2026 revokes
  from 2027-01-04. They break in 26 days.
- **StaleCodeRef**:
  - the Companies Code (CSC arts. 149 and 245) and CIRE art. 164 still cite pre-2013 CPC numbering;
  - DL 28/1984 punishes an offence "com a pena prevista no artigo 393.º do Código Penal", an article that no
    longer exists in the current Penal Code.

## Not covered yet

- Laws DRE does not consolidate, including annual budget laws. They come later, from DRE's own pages.
- 1,161 fetched diplomas have no article structure (single-text acts, treaties, rulings). They are stored but not
  formalized article by article.
- Substantive tax loopholes beyond broken or stale references and sunsets: definitions that conflict between codes,
  and obligations with no matching RGIT sanction. This is the next pass.

## Files

- `PtLaw/Basic.lean`: the model (acts, articles, statuses, refs) and the predicates.
- `Gen/Acts/*.lean`, `Gen/Findings/*.lean`: the generated formalization and the finding theorems (`lake build Gen`).
- `results/findings.jsonl`: every finding with its snippet, plus who revoked the target and when.
- `results/ebf_sunset.md`: the EBF sunset analysis.
- `tools/`: `dre_api.py` (fetch), `dre_articles.py`, `dre_refs.py`, `gen_lean.py`.
