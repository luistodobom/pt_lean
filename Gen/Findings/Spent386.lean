import PtLaw.Basic
import Gen.Acts.S386
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 320/1980 art. único (decreto): Os transportes a que se referem os n.os 6 e 7 do artigo 20.º do Regulamento sobre Transportes de Produtos Explosivos por Estrada, aprovado pelo Decreto-Lei n.º 143/79, de 23 de Maio, podem, até 1 de Maio de 1981, ser efe -/
theorem Spent_20544 : dateBefore 1 5 1981 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings