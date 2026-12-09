import PtLaw.Basic
import Gen.Acts.S825
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 233/2011 art. 1 (decreto): O artigo 6.º da Portaria n.º 161/2011, de 18 de Abril, passa a ter a seguinte redacção: "Artigo 6.º [...] 1 - ... 2 - ... 3 - Na RAA e na RAM, os pedidos de pagamento relativos ao 1.º semestre devem ser apresentados até  -/
theorem Spent_22025 : dateBefore 15 6 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 74/2011 art. 28 (decreto): 1 - A Direcção-Geral da Administração da Justiça realiza um movimento extraordinário de oficiais de justiça para o preenchimento, nomeadamente, dos lugares existentes nas comarcas objecto do presente decreto-lei. 2 - Não -/
theorem Spent_22026 : dateBefore 31 12 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 80/2011 art. 4 (decreto): As autorizações de colocação no mercado concedidas para produtos fitofarmacêuticos contendo a substância activa pirimifos-metilo são revistas até 31 de Outubro de 2011, em conformidade com o Decreto-Lei n.º 94/98, de 15  -/
theorem Spent_22027 : dateBefore 31 10 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings