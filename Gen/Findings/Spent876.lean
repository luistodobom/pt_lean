import PtLaw.Basic
import Gen.Acts.S876
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 191/2015 art. 1 (decreto): O presente decreto-lei tem por objeto estabelecer os termos e condições aplicáveis à avaliação de desempenho dos trabalhadores médicos nos anos de 2011 e 2012, bem como as condições de suprimento da avaliação dos mesmos  -/
theorem Spent_22229 : dateBefore 31 12 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 285/2015 art. 4 (decreto): As teses e trabalhos referentes a graus de doutor conferidos entre a data de entrada em vigor do Decreto-Lei n.º 115/2013, de 7 de agosto, e a data de entrada em vigor da presente portaria que ainda não tenham sido depos -/
theorem Spent_22230 : dateBefore 31 7 2016 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 285/2015 art. 5 (decreto): 1 - Os graus de mestre conferidos entre a data de entrada em vigor do Decreto-Lei n.º 115/2013, de 7 de agosto, e a data de entrada em vigor da presente portaria, devem ser registados, até 31 de dezembro de 2016, no Regi -/
theorem Spent_22231 : dateBefore 31 12 2016 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DR 16/2015 art. 5 (decreto): 1 - Até à publicação da portaria referida no n.º 2 do artigo 45.º mantêm-se em vigor os artigos 40.º a 44.º do Decreto Regulamentar n.º 43/87, de 17 de julho. 2 - As autorizações de aumento da potência do motor propulsor -/
theorem Spent_22232 : dateBefore 11 12 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings