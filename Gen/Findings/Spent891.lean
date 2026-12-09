import PtLaw.Basic
import Gen.Acts.S891
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 72/2017 art. 1 (decreto): Dentro do volume de emissão de moeda metálica aprovado pelo Banco Central Europeu, a Imprensa Nacional-Casa da Moeda, S. A. (INCM), fica autorizada a cunhar, no ano de 2017, duas emissões comemorativas da moeda corrente  -/
theorem Spent_22334 : dateBefore 31 12 2017 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Resolução da Assembleia Legislativa da Região Autónoma da Madeira 6/2017/M art. 4 (decreto): O presente diploma vigora até ao dia 31 de dezembro de 2019. Aprovada em Sessão Plenária da Assembleia Legislativa da Região Autónoma da Madeira, em 26 de janeiro de 2017. O Presidente da Assembleia Legislativa, José Lin -/
theorem Spent_22335 : dateBefore 31 12 2019 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings