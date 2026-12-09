import PtLaw.Basic
import Gen.Acts.S200
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 48711/1968 art. 2 (decreto): Em 1968 ... 1571331$00 Em 1969 ... 16117600$00 § único. A importância fixada para o ano de 1969 será acrescida do saldo apurado no ano de 1968. Marcello Caetano - João Augusto Dias Rosas - Rui Alves da Silva Sanches - Lo -/
theorem Spent_19714 : dateBefore 31 12 1969 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 48728/1968 art. 2 (decreto): Os encargos resultantes da execução deste diploma serão satisfeitos no ano de 1970 pela verba do Orçamento Geral do Estado "Encargos Gerais da Nação - Forças militares extraordinárias no ultramar», de forma que não exced -/
theorem Spent_19715 : dateBefore 31 12 1970 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 48750/1968 art. 12 (decreto): É mantido em vigor, no ano de 1969, o imposto extraordinário para a defesa de Angola, o qual se regerá pelas normas dos Decretos n.os 48272 e 48444, de, respectivamente, 11 de Março e 21 de Junho de 1968, com as necessár -/
theorem Spent_19716 : dateBefore 31 12 1969 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 48750/1968 art. 21 (decreto): No ano de 1969 ficam as províncias de Cabo Verde, Guiné, S. Tomé e Príncipe e Timor dispensadas de concorrer para as despesas que, nos termos legais, devem constituir encargo comum das diversas províncias ultramarinas. -/
theorem Spent_19717 : dateBefore 31 12 1969 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings