import PtLaw.Basic
import Gen.Acts.S347
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 39/1978 art. 210 (decreto): Até 31 de Dezembro de 1980 os juízes de direito podem requerer o ingresso na magistratura do Ministério Público, por integração no quadro de delegados do procurador da República. -/
theorem Spent_20408 : dateBefore 31 12 1980 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 65/1978 art. único (decreto): 2 - Findo este, se as condições ainda o aconselharem, poderá esse prazo ser prorrogado, por iguais períodos, mediante despacho do Secretário de Estado da Cultura, até serem alcançados os objectivos tidos em vista. Mário  -/
theorem Spent_20409 : dateBefore 21 6 1978 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 182-A/1978 art. 12 (decreto): Até à data do vencimento dos primeiros juros, a Junta do Crédito Público entregará a cada uma das instituições de crédito que tenham participado na colocação uma ordem de pagamento da importância correspondente aos juros -/
theorem Spent_20411 : dateBefore 15 1 1979 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 182/1978 art. 3 (decreto): A competência atribuída ao Ministério das Finanças e do Plano pelo artigo 3.º do Decreto-Lei n.º 46976, de 27 de Abril de 1966, abrangerá todos os encargos inerentes à realização da participação de Portugal no capital so -/
theorem Spent_20412 : dateBefore 27 4 1966 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings