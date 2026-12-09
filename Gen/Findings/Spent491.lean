import PtLaw.Basic
import Gen.Acts.S491
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DR 31/1987 art. 4 (decreto): 1 - O pagamento das importâncias a que se referem as alíneas c) e d) do n.º 1 do artigo 2.º será efectuado na Tesouraria da Fazenda Pública do Concelho de Grândola até ao dia 10 de cada mês, em relação ao mês anterior, m -/
theorem Spent_20878 : dateBefore 18 3 1969 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings