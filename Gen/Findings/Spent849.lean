import PtLaw.Basic
import Gen.Acts.S849
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 45/2013 art. 4 (decreto): 1 - A duração do estágio de ingresso referido no n.º 1 do artigo 70.º é reduzida para 12 meses, relativamente à via académica do XXIX Curso Normal de Formação para as Magistraturas Judicial e do Ministério Público. 2 - O -/
theorem Spent_22116 : dateBefore 15 7 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 227/2013 art. 7 (decreto): 1 - A formação deve decorrer no período compreendido entre 1 de novembro de 2013 e 31 de maio de 2014. 2 - A duração total dos percursos de formação varia entre 400 e 600 horas e decorre durante o período normal de traba -/
theorem Spent_22117 : dateBefore 31 5 2014 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 227/2013 art. 7 (anexo2): 1 - A formação deve ocorrer no período compreendido entre 1 de novembro de 2013 e 31 de maio de 2014. 2 - A duração total dos percursos de formação varia entre 400 e 600 horas e decorre durante o período normal de trabal -/
theorem Spent_22118 : dateBefore 31 5 2014 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings