import PtLaw.Basic
import Gen.Acts.S626
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 108/1997 art. 1 (decreto): «5 - Considera-se que a enfiteuse se constituiu por usucapião se: a) Desde, pelo menos, 15 de Março de 1946 até à extinção da enfiteuse o prédio rústico, ou a sua parcela, foi cultivado por quem não era proprietário com  -/
theorem Spent_21374 : dateBefore 16 3 1976 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 255/1997 art. 4 (decreto): 1 - A aprovação do empréstimo pela assembleia municipal, para efeitos do presente diploma, deve ser efectuada até 30 de Outubro de 1997. 2 - O prazo para a contratação dos empréstimos termina em 15 de Novembro de 1997. -/
theorem Spent_21375 : dateBefore 15 11 1997 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 1029/1997 art. 2 (decreto): Sem prejuízo do disposto na alínea b) do n.º 7 do capítulo II do Regulamento anexo à Portaria n.º 430/97, de 1 de Julho, têm acesso aos apoios financeiros criados pela presente portaria as entidades que desenvolvam as cu -/
theorem Spent_21376 : dateBefore 31 12 1997 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings