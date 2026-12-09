# pt_lean

A Lean 4 formalization of Portuguese legislation, used to search it for issues: references to revoked or
nonexistent provisions, stale code numbering, expired tax benefits, obsolete terms, spent provisions and typos.
Tax law comes first.

Source: the official consolidated legislation of the Diário da República (DRE).

## Pipeline

    python3 tools/dre_api.py catalog                 # DRE sitemap -> data/dre_api/catalog.jsonl
    python3 tools/dre_api.py fetch --limit 100000    # consolidated texts -> data/dre_api/diplomas/
    python3 tools/dre_articles.py                    # -> data/dre.sqlite3 (acts, article fragments)
    python3 tools/dre_refs.py                        # cross-references
    python3 tools/gen_lean.py                        # -> Gen/Acts, Gen/Findings, results/findings.jsonl
    lake build Gen                                   # kernel-checks every finding

- `PtLaw/Basic.lean`: the model and the predicates.
- `Gen/`: the generated formalization (one theorem per finding).
- `results/REPORT.md`: the findings report.
