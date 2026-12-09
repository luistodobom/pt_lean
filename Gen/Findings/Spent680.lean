import PtLaw.Basic
import Gen.Acts.S680
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 199/2001 art. 1 (decreto): O artigo 8.º do Decreto-Lei n.º 332-A/2000, de 30 de Dezembro, passa a ter a seguinte redacção: «Artigo 8.º Regime transitório 1 - Até 29 de Junho de 2001, data em que entrará em vigor o modelo de passaporte temporário a -/
theorem Spent_21568 : dateBefore 29 6 2001 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 776/2001 art. 20 (decreto): São exclusivamente admitidos como candidatos ao primeiro curso de formação: a) Os procuradores a que se referem os n.os 1 e 2 do artigo 2.º do Decreto-Lei n.º 445/99, de 3 de Novembro, com a redacção introduzida pelo Dec -/
theorem Spent_21570 : dateBefore 31 12 1999 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings