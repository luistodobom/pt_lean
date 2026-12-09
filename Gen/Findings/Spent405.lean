import PtLaw.Basic
import Gen.Acts.S405
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DR 53/1981 art. 1 (decreto): Os adidos que à data da entrada em vigor do presente diploma se encontrem integrados no quadro de supranumerários criado no Ministério da Educação e Ciência pela Portaria n.º 136/79, de 28 de Março, e ainda aqueles que,  -/
theorem Spent_20614 : dateBefore 31 12 1980 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 1002/1981 art. 24 (decreto): 2 - As dúvidas serão resolvidas por despacho conjunto do Primeiro-Ministro ou do membro do Governo em quem delegar e do membro do Governo que tiver a seu cargo a função pública. 3 - O presente Regulamento vigorará até à  -/
theorem Spent_20615 : dateBefore 12 11 1981 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 324/1981 art. 29 (decreto): a) Durante o mês de Janeiro - as importâncias deduzidas no mês de Dezembro do ano anterior; b) Durante os meses de Abril, Julho e Outubro - as importâncias deduzidas nos trimestres imediatamente anteriores; c) Durante o  -/
theorem Spent_20616 : dateBefore 21 11 1981 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings