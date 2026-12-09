import PtLaw.Basic
import Gen.Acts.S072
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 301-A/2018 art. 2-A (corpo): 1 - Até 30 de abril de 2022, a taxa do ISP aplicável à gasolina com teor de chumbo igual ou inferior a 0,013 g por litro, classificada pelos códigos NC 2710 11 41 a 2710 11 49, é de (euro) 506,64 por 1000 l. 2 - Durante  -/
theorem Spent_18332 : dateBefore 30 4 2022 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 314-A/2018 art. 2 (corpo): 1 - Para efeitos do disposto nos n.os 1 e 5 do artigo 10.º do Decreto-Lei n.º 97/2015, de 1 de junho, com as alterações introduzidas pelo Decreto-Lei n.º 115/2017, de 7 de setembro, os países de referência são Espanha, F -/
theorem Spent_18333 : dateBefore 31 12 2019 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 314-A/2018 art. 3 (corpo): Excecionalmente, no ano de 2019, da aplicação do regime de revisão anual de preços previsto no artigo 16.º da Portaria n.º 195-C/2015, de 30 de junho, na sua atual redação, não pode resultar uma redução superior a 5 % em -/
theorem Spent_18334 : dateBefore 31 12 2019 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 337-C/2018 art. 1 (decreto): 1 - A presente portaria estabelece o regime de comparticipação do Estado no preço dos tratamentos termais prescritos nos Cuidados de Saúde Primários do Serviço Nacional de Saúde (SNS). 2 - O regime de comparticipação a q -/
theorem Spent_18335 : dateBefore 31 12 2023 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 337-C/2018 art. 7 (decreto): O valor máximo do projeto-piloto durante o ano de 2023 é de (euro) 600 000. -/
theorem Spent_18336 : dateBefore 31 12 2023 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 16/2019 art. 1 (decreto): A Imprensa Nacional-Casa da Moeda, S. A. (INCM), fica autorizada, dentro do volume de emissão de moeda metálica aprovado pelo Banco Central Europeu, a cunhar, no ano de 2019, duas emissões comemorativas da moeda corrente -/
theorem Spent_18337 : dateBefore 31 12 2019 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 200/2019 art. 2 (corpo): A declaração inicial das entidades sujeitas ao RCBE constituídas à data de entrada em vigor da presente portaria deve ser efetuada, de forma faseada, nos termos seguintes: a) Até 31 de outubro de 2019, as entidades sujei -/
theorem Spent_18338 : dateBefore 30 11 2019 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings