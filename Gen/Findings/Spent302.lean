import PtLaw.Basic
import Gen.Acts.S302
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 790/1975 art. 1 (decreto): São prorrogados até 31 de Março de 1976 os prazos estabelecidos nos artigos 1.º e 2.º do Decreto-Lei n.º 288-A/75, de 12 de Junho, com excepção das empresas nacionalizadas dependentes do Ministério das Finanças. -/
theorem Spent_20260 : dateBefore 31 3 1976 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 17/1976 art. único (decreto): 1. Fica autorizado o secretário de Estado do Orçamento a alterar, por despacho, as disposições do Regulamento das Alfândegas, aprovado pelo Decreto n.º 31730, de 15 de Dezembro de 1941, que sejam passíveis de modificaçõe -/
theorem Spent_20261 : dateBefore 31 12 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 35/1976 art. 3 (decreto): Os proprietário dos terrenos que constituem a reserva ficam interditos de fazer quaisquer obras ou construções ou plantações de espécies arbóreas ou arbustivas com carácter de permanência, até à aprovação do respectivo p -/
theorem Spent_20262 : dateBefore 11 12 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings