import PtLaw.Basic
import Gen.Acts.S808
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 785/2010 art. único (decreto): Os coeficientes de desvalorização da moeda a aplicar aos bens e direitos alienados durante o ano de 2010, cujo valor deva ser actualizado nos termos dos artigos 47.º do Código do Imposto sobre o Rendimento das Pessoas Co -/
theorem Spent_21977 : dateBefore 31 12 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 813/2010 art. 1 (decreto): O artigo 16.º da Portaria n.º 441/2009, de 27 de Abril, com a redacção que lhe foi conferida pela Portaria n.º 256/2010, de 6 de Maio, passa a ter a seguinte redacção: "Artigo 16.º [...] 1 - O pedido de pagamento deve se -/
theorem Spent_21978 : dateBefore 2 9 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings