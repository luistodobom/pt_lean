import PtLaw.Basic
import Gen.Acts.S414
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 247/1982 art. 2 (decreto): A autorização concedida ao Governo pelo n.º 2 do artigo 11.º do Decreto-Lei n.º 43341, de 22 de Novembro de 1960, abrangerá todos os encargos inerentes à realização da participação de Portugal no capital social do BIRD a -/
theorem Spent_20650 : dateBefore 22 11 1960 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 255-A/1982 art. 22 (decreto): Os proprietários dos veículos automóveis que utilizem carburantes ou combustíveis normais ou de substituição definidos no Decreto-Lei n.º 32440, de 24 de Novembro de 1942, não sujeitos aos mesmos impostos que oneram a ga -/
theorem Spent_20651 : dateBefore 24 11 1942 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 255-A/1982 art. 3 (decreto): 1 - As prestações do imposto de compensação são sempre devidas por inteiro e uma única vez em cada trimestre, independentemente da verificação de quaisquer alterações à situação do veículo durante aquele período. 2 - Qua -/
theorem Spent_20652 : dateBefore 28 10 1963 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings