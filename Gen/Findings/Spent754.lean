import PtLaw.Basic
import Gen.Acts.S754
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 794-A/2007 art. 1 (decreto): Até 31 de Dezembro de 2007, a promoção da liquidação do imposto municipal sobre transmissões onerosas de imóveis, nos termos da alínea c) do n.º 1 do artigo 8.º do Decreto-Lei n.º 263-A/2007, de 23 de Julho, apenas é efe -/
theorem Spent_21801 : dateBefore 31 12 2007 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 834/2007 art. 1 (decreto): Com a presente portaria é alterado o artigo 52.º da Portaria n.º 1230/2006, de 15 de Novembro, na redacção que lhe foi dada pela Portaria n.º 239/2007, de 9 de Março, o qual passa a ter a seguinte redacção: "Artigo 52.º  -/
theorem Spent_21802 : dateBefore 31 12 2007 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings