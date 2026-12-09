import PtLaw.Basic
import Gen.Acts.S571
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 200/1993 art. 8 (decreto): Até à efectiva extinção das direcções ou chefias das armas e serviços do Exército (DA/DS/CS), os CASE funcionam nestes órgãos, com as funções específicas agora estabelecidas, sendo presididos pelos respectivos directores -/
theorem Spent_21139 : dateBefore 28 5 1993 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings