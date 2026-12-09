import PtLaw.Basic
import Gen.Acts.S709
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 1274/2003 art. 53 (decreto): O Plano de Intervenção para a Península de Setúbal vigora até 31 de Dezembro de 2006. O Secretário de Estado do Trabalho, Luís Miguel Pais Antunes, em 15 de Outubro de 2003. -/
theorem Spent_21656 : dateBefore 31 12 2006 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 302/2003 art. 5 (decreto): À Escola continua a aplicar-se o regime de funcionamento previsto no Decreto-Lei n.º 24/94, de 27 de Janeiro, até 31 de Dezembro de 2005. Visto e aprovado em Conselho de Ministros de 31 de Outubro de 2003. - José Manuel  -/
theorem Spent_21657 : dateBefore 31 12 2005 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings