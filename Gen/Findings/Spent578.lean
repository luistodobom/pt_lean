import PtLaw.Basic
import Gen.Acts.S578
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 71/1993 art. 2 (decreto): 1 - O prazo a que se refere o n.º 7 do artigo 23.º do Decreto-Lei n.º 83/93, de 18 de Março, é prorrogado até 31 de Agosto de 1994 ou até à conclusão dos concursos de ingresso do pessoal não docente nos quadros distritai -/
theorem Spent_21164 : dateBefore 31 8 1994 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 21/1993/M art. 3 (decreto): 1 - Os saldos das dotações destinadas ao temporal de Outubro de 1993 poderão excepcionalmente ser depositados em conta especial utilizável para a liquidação das respectivas despesas, devendo, todavia, tal conta ser encer -/
theorem Spent_21165 : dateBefore 30 6 1994 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings