import PtLaw.Basic
import Gen.Acts.S434
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 348/1983 art. 12 (decreto): Até à data do vencimento dos primeiros juros, a Junta do Crédito Público entregará a cada uma das instituições de crédito que tenham participado na colocação uma ordem de pagamento da importância correspondente aos juros -/
theorem Spent_20700 : dateBefore 3 4 1984 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 33/1983/A art. 25 (decreto): 1 - No primeiro concurso para o preenchimento dos lugares do quadro de educadores de infância que vier a realizar-se nos termos do artigo 3.º do presente diploma não é aplicável o disposto no artigo 17.º 2 - Após a publi -/
theorem Spent_20701 : dateBefore 15 9 1983 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings