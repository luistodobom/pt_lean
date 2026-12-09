import PtLaw.Basic
import Gen.Acts.S923
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 165/2019 art. 3 (decreto): As alterações ao Código do IVA introduzidas pelo presente decreto-lei são objeto de avaliação até 31 de dezembro de 2022. -/
theorem Spent_22475 : dateBefore 31 12 2022 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 405-A/2019 art. 2 (decreto): 1 - Para efeitos do disposto nos n.os 1 e 5 do artigo 10.º do Decreto-Lei n.º 97/2015, de 1 de junho, com as alterações introduzidas pelo Decreto-Lei n.º 115/2017, de 7 de setembro, os países de referência são Espanha, F -/
theorem Spent_22476 : dateBefore 31 12 2020 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 405-A/2019 art. 3 (decreto): Excecionalmente e, no ano de 2020, da aplicação do regime de revisão anual de preços previsto no artigo 16.º da Portaria n.º 195-C/2015, de 30 de junho, na sua atual redação, não pode resultar uma redução superior a 5 %  -/
theorem Spent_22477 : dateBefore 31 12 2020 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings