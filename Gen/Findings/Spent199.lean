import PtLaw.Basic
import Gen.Acts.S199
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 48682/1968 art. 1 (decreto): Para execução do programa de obras e instalações integrado no III Plano de Fomento, é a Administração dos Portos do Douro e Leixões autorizada a contrair, no ano de 1968, o empréstimo de 25000 contos, mediante contrato c -/
theorem Spent_19713 : dateBefore 31 12 1968 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings