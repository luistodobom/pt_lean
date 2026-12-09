import PtLaw.Basic
import Gen.Acts.S534
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 489/1990 art. 50 (decreto): 1 - Excepcionalmente, no ano de 1990, os candidatos pelo contingente de emigrantes e seus familiares ficarão dispensados da realização de provas específicas. 2 - O peso atribuído às classificações das provas específicas  -/
theorem Spent_20976 : dateBefore 31 12 1990 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 221/1990 art. 4 (decreto): 1 - Os pedidos de empréstimo são apresentados às instituições de crédito até 120 dias após a entrada em vigor deste diploma. 2 - ... 3 - ... Visto e aprovado em Conselho de Ministros de 24 de Maio de 1990. - Aníbal Antón -/
theorem Spent_20977 : dateBefore 20 6 1990 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 13/1990/M art. 11 (decreto): No ano de 1990 a aquisição e o aluguer de veículos com motor destinados ao transporte de pessoas e bens, incluindo ambulâncias, pelos serviços da administração pública regional e pelas pessoas colectivas de utilidade púb -/
theorem Spent_20978 : dateBefore 31 12 1990 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings