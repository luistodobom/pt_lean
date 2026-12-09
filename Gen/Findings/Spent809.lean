import PtLaw.Basic
import Gen.Acts.S809
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 839/2010 art. único (decreto): "Artigo 75.º [...] 1 - ... 2 - ... 3 - ... 4 - ... 5 - ... 6 - ... 7 - Sem prejuízo do disposto no n.º 1, os candidatos do concurso IM 2007-A (formação específica), podem realizar as provas de avaliação final na época de -/
theorem Spent_21979 : dateBefore 25 8 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 99/2010 art. 5 (decreto): É alterado o artigo 33.º do Decreto-Lei n.º 116/2008, de 4 de Julho, na sua redacção actual, que passa a ter a seguinte redacção: "Artigo 33.º [...] 1 - ... 2 - É gratuito o registo dos factos titulados antes da data da  -/
theorem Spent_21980 : dateBefore 2 12 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings