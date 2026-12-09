import PtLaw.Basic
import Gen.Acts.S400
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 195/1981 art. 3 (decreto): 1 - Por efeito da capitalização prevista no n.º 1 do artigo 6.º da Lei n.º 36/80, serão entregues aos usufrutuários e outros indemnizandos com direitos análogos cautelas correspondentes ao valor dos juros vencidos até 31 -/
theorem Spent_20597 : dateBefore 31 12 1979 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 199/1981 art. 12 (decreto): Até à data de vencimento dos primeiros juros, a Junta do Crédito Público entregará a cada uma das instituições de crédito que tenham participado na colocação uma ordem de pagamento da importância correspondente aos juros -/
theorem Spent_20598 : dateBefore 15 4 1982 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings