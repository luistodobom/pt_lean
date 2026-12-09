import PtLaw.Basic
import Gen.Acts.S242
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 20/1972 art. 3 (decreto): O quadro considera-se transitòriamente alterado quanto à igualdade do número de escriturários-dactilógrafos de 1.ª e 2.ª classes que dele devem fazer parte, de harmonia com o número de lugares de 1.ª e 2.ª classes result -/
theorem Spent_19924 : dateBefore 24 11 1969 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 20/1972 art. 6 (decreto): Até à realização das necessárias alterações orçamentais, os encargos com a execução do disposto neste decreto-lei serão satisfeitos por conta das disponibilidades das dotações inscritas para pessoal no orçamento do Minis -/
theorem Spent_19925 : dateBefore 12 1 1972 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 23/1972 art. 5 (decreto): Será abonada ao funcionário a que se refere o artigo 2.º do presente diploma a importância correspondente à diferença de vencimentos de motorista de 2.ª classe para motorista de 1.ª classe desde a entrada em vigor do Dec -/
theorem Spent_19926 : dateBefore 12 1 1972 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings