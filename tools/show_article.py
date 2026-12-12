import sqlite3,sys
db=sqlite3.connect('data/dre.sqlite3')
key=sys.argv[1]
for spec in sys.argv[2:]:
    ctx,label=spec.split(':') if ':' in spec else (None,spec)
    q="select f.ctx,f.label,f.epigraph,f.vigor,f.revoked,f.state,f.text from frags f join acts a on a.id=f.act_id where a.key=? and f.label=?"
    args=[key,label]
    if ctx: q+=" and f.ctx=?"; args.append(ctx)
    for r in db.execute(q,args):
        print(f"=== {key} [{r[0]}] art {r[1]} — {r[2]} (vigor {r[3]}, revoked {r[4]}, state {r[5]})\n{r[6]}\n")
