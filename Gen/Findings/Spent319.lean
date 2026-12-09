import PtLaw.Basic
import Gen.Acts.S319
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 820/1976 art. 2 (decreto): É autorizada a 9.ª Delegação da Direcção-Geral da Contabilidade Pública a mandar satisfazer, em conta da verba inscrita no capítulo 16.º, artigo 132.º, n.º 1, consignada a "Despesas com a descolonização ...», do actual o -/
theorem Spent_20316 : dateBefore 31 12 1971 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 825/1976 art. 7 (decreto): Serão isentos de procedimento penal pela posse ou porte ilegal de armas os detentores do armamento ou material de guerra proibido, discriminado no artigo 3.º do Decreto-Lei n.º 207-A/75, de 17 de Abril, que dele fizerem  -/
theorem Spent_20317 : dateBefore 31 12 1976 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings