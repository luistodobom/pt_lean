import PtLaw.Basic
import Gen.Acts.S846
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- RAR 28/2013 art. 54 (decreto): 1 - As Partes reiteram os seus compromissos respectivos no âmbito do Acordo Geral sobre o Comércio dos Serviços. 2 - As Partes comprometem-se a, até 1 de Janeiro de 2009, alargar o âmbito de aplicação do presente Acordo, -/
theorem Spent_22097 : dateBefore 1 1 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 104/2013 art. 1 (decreto): Durante o ano de 2013, os apoios financeiros ao funcionamento das equipas de sapadores florestais, objeto de protocolos válidos celebrados com as respetivas entidades detentoras ao abrigo dos artigos 14.º e 17.º n.os 1,  -/
theorem Spent_22098 : dateBefore 31 12 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 123/2013 art. 10 (decreto): 1 - O controlo administrativo é efetuado pelo IFAP, I.P., de forma sistemática, recaindo sobre todos os pedidos de apoio antes do respetivo pagamento e visam a conformidade da elegibilidade do beneficiário e do montante  -/
theorem Spent_22099 : dateBefore 30 1 2015 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 125/2013 art. 4 (decreto): 1 - A aplicação do disposto no n.º 13 do artigo 14.º da LOE/2013 depende da apresentação, em simultâneo com informação que realiza e fundamenta, de forma detalhada e explícita, o pedido de aplicação do n.º 13 do referido -/
theorem Spent_22100 : dateBefore 15 4 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 141/2013 art. 1 (decreto): A Imprensa Nacional-Casa da Moeda, S. A. (INCM), fica autorizada, dentro do volume de emissão de moeda metálica aprovado pelo Banco Central Europeu, a cunhar, no ano de 2013, a emissão comemorativa da moeda corrente de ( -/
theorem Spent_22101 : dateBefore 31 12 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 141/2013 art. 3 (decreto): O limite de emissão comemorativa da moeda corrente a que se refere o artigo 1.º é de (euro) 1 050 000 e a INCM, dentro deste limite, é autorizada a cunhar até 15 000 moedas com acabamento BNC e até 10 000 moedas com acab -/
theorem Spent_22102 : dateBefore 13 3 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings