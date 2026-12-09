import PtLaw.Basic
import Gen.Acts.S791
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 1264/2009 art. 2 (decreto): Os anúncios serão publicitados, durante o prazo em que decorrer o procedimento, no sítio da Direcção-Geral do Tesouro e Finanças - www.dgtf.pt - e ou no sítio do instituto público proprietário do imóvel objecto do proced -/
theorem Spent_21932 : dateBefore 24 9 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings