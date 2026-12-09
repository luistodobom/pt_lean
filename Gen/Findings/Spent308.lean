import PtLaw.Basic
import Gen.Acts.S308
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 292-A/1976 art. 7 (decreto): O aviso de abertura de concurso para professores efectivos do ensino secundário referido no presente diploma, relativo ao ano de 1976, será publicado no Diário da República até 26 de Abril de 1976, e substitui, para todo -/
theorem Spent_20275 : dateBefore 31 12 1976 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 316-B/1976 art. 1 (decreto): 1. Os avisos de abertura dos estágios previstos no Decreto-Lei n.º 49119, de 14 de Julho de 1969, e nos Decretos n.os 49204 e 49205, de 25 de Agosto de 1969, serão publicados no Diário da República simultaneamente e até  -/
theorem Spent_20277 : dateBefore 25 8 1969 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings