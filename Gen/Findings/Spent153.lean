import PtLaw.Basic
import Gen.Acts.S153
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 46330/1965 art. 2 (decreto): Como consequência da prorrogação a que se refere o artigo anterior, fica a Direcção-Geral dos Edifícios e Monumentos Nacionais autorizada a despender no ano de 1965, com pagamentos ao autor do projecto, por virtude do co -/
theorem Spent_19237 : dateBefore 31 12 1966 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 46332/1965 art. 149 (decreto): ... 354875$00 Ministério das Finanças Capítulo 1.º "Encargos da dívida pública»: Artigo 1.º "Juros», n.º 1) "Dívida pública fundada, a cargo da Junta do Crédito Público», alínea 3 "Amortizável externa»: "Empréstimo exter -/
theorem Spent_19238 : dateBefore 18 1 1965 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 46332/1965 art. 7 (decreto): "Fundo de compra de títulos do empréstimo externo de 5 3/4 por cento, amortizável até 1985», n.º 1) "Para compra de títulos deste empréstimo, nos termos do artigo 5.º do Decreto n.º 46157, de 18 de Janeiro de 1965» ... 5 -/
theorem Spent_19239 : dateBefore 18 1 1965 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings