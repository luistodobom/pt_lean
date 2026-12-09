import PtLaw.Basic
import Gen.Acts.S233
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 220/1971 art. 6 (decreto): (transitório). São mantidos, até rescisão dos respectivos contratos, os abonos desta natureza que estão sendo efectuados, desde que os seus quantitativos sejam superiores aos fixados nos despachos referidos nos artigos 1 -/
theorem Spent_19886 : dateBefore 19 5 1971 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 235/1971 art. único (decreto): São dispensados do visto e da publicação, referidos no § 1.º do artigo 6.º e no artigo 24.º do Decreto n.º 22257, de 25 de Fevereiro de 1933, os despachos ministeriais proferidos ao abrigo do Decreto-Lei n.º 69/70, de 27 -/
theorem Spent_19887 : dateBefore 19 5 1971 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 280/1971 art. 18 (decreto): a) Outorgar nos contratos a celebrar pelo Gabinete; b) Propor a constituição de serviços e de comissões de estudo; c) Superintender na gestão do pessoal; d) Autorizar despesas, nos termos e até aos limites permitidos por -/
theorem Spent_19888 : dateBefore 25 8 1969 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings