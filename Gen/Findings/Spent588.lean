import PtLaw.Basic
import Gen.Acts.S588
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 225/1994 art. 1 (decreto): As importâncias devidas por contribuições, impostos, taxas ou outras receitas administradas pela Direcção-Geral das Contribuições e Impostos provenientes de obrigações cujo prazo de cobrança voluntária tenha terminado at -/
theorem Spent_21215 : dateBefore 31 12 1993 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 225/1994 art. 10 (decreto): 1 - Mantêm-se em vigor os regimes de pagamento em prestações já autorizados, salvo se o interessado declarar, por escrito ou termo no processo, até 30 de Novembro de 1994, a sua opção pelo regime previsto no presente dip -/
theorem Spent_21216 : dateBefore 30 11 1994 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings