import PtLaw.Basic
import Gen.Acts.S238
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 453/1971 art. 2 (decreto): 2. Em 1971 - 10000000$00. 3. Em 1972 - 9798301$50, que poderá ser acrescida até ao montante de 11778131$70. 4. Às importâncias a despender em cada ano acrescem os saldos apurados nos anos anteriores. Marcello Caetano - J -/
theorem Spent_19899 : dateBefore 15 10 1971 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 455/1971 art. 9 (decreto): Fica o Governo da província autorizado a prorrogar, até 31 de Dezembro do corrente ano, o prazo de validade do concurso para a admissão e promoção de guardas de 2.ª classe do Corpo de Polícia de Segurança Pública, aberto -/
theorem Spent_19900 : dateBefore 20 7 1968 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings