import PtLaw.Basic
import Gen.Acts.S758
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Resolução da Assembleia Legislativa da Região Autónoma dos Açores 19/2007/A art. 5 (decreto): Até 18 de Outubro de 2007, a CEAPRA deverá apresentar o seu relatório, bem como eventuais propostas de alteração, na generalidade ou na especialidade, para os efeitos previstos no n.º 2 do artigo 149.º do Regimento. -/
theorem Spent_21806 : dateBefore 18 10 2007 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 365/2007 art. 3 (decreto): 1 - A comercialização dos géneros alimentícios que não estejam conformes com o presente decreto-lei é permitida até 23 de Dezembro de 2008, salvo o disposto no número seguinte. 2 - Os géneros alimentícios que não estejam -/
theorem Spent_21807 : dateBefore 23 12 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings