import PtLaw.Basic
import Gen.Acts.S822
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 112-B/2011 art. 1 (decreto): No ano de 2011, os prazos fixados no n.º 2 do artigo 5.º e no n.º 3 do artigo 6.º da Portaria n.º 312-A/2010, de 11 de Junho, na redacção dada pela Portaria n.º 337-A/2010, de 16 de Junho, são adiados por um período de t -/
theorem Spent_22012 : dateBefore 31 12 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 125/2011 art. 1 (decreto): 1 - A concessão da zona de caça turística da Aniza (processo n.º 2093-AFN) fica isenta do pagamento da taxa anual devida pela sua manutenção e relativa a uma área de 1571 ha, com início no ano de 2011. 2 - Esta isenção m -/
theorem Spent_22013 : dateBefore 31 12 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings