import PtLaw.Basic
import Gen.Acts.S366
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 93/1979 art. único (decreto): É autorizada a Santa Casa da Misericórdia de Lisboa a celebrar um termo adicional ao contrato a que se refere o artigo 1.º do Decreto-Lei n.º 61/78, de 30 de Junho, para o fornecimento dos bilhetes para os concursos das  -/
theorem Spent_20495 : dateBefore 13 8 1979 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DR 50/1979 art. 4 (decreto): 2 - Tratando-se de rendimentos isentos temporariamente das contribuições e impostos indicados no número anterior, a matéria colectável será determinada de harmonia com o estabelecido nos respectivos códigos e na primeira -/
theorem Spent_20496 : dateBefore 30 9 1979 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings