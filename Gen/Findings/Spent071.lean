import PtLaw.Basic
import Gen.Acts.S071
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 178/2017 art. 3 (corpo): Até 31 de dezembro de 2017 o Balcão Único dos Tribunais Administrativos e Fiscais funciona apenas, a título experimental, no Tribunal Administrativo e Fiscal de Sintra. -/
theorem Spent_18325 : dateBefore 31 12 2017 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 181/2017 art. 8 (corpo): 1 - É revogada a Portaria n.º 145/2010, de 10 de março, com efeitos a partir de 31 de julho de 2017. 2 - Sem prejuízo do disposto no número anterior, a consulta de certidões permanentes de registo de nascimento mantém-se -/
theorem Spent_18326 : dateBefore 31 7 2017 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 323/2017 art. 21 (decreto): 1 - São abrangidos pelo regime de apoio previsto na presente portaria, os direitos de replantação obtidos por transferência, nos termos da Portaria n.º 700/2008, de 29 de julho, bem como as autorizações resultantes da su -/
theorem Spent_18327 : dateBefore 30 6 2018 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 166/2017 art. 18 (decreto): A operação, incluindo a candidatura e os pedidos de pagamento, está sujeita a ações de controlo administrativo e in loco a partir da data da submissão autenticada do termo de aceitação, nos termos previstos no Regulament -/
theorem Spent_18328 : dateBefore 17 7 2014 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 359/2017 art. 2 (corpo): 1 - Para efeitos do disposto nos n.os 1 e 5 do artigo 10.º do Decreto-Lei n.º 97/2015, de 1 de junho, com as alterações introduzidas pelo Decreto-Lei n.º 115/2015, de 7 de setembro, os países de referência são Espanha, F -/
theorem Spent_18329 : dateBefore 31 12 2018 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 173-A/2018 art. 6 (corpo): 1 - Até 30 de novembro de 2018, após a receção do parecer favorável da CCDR a que se refere o artigo anterior, o município apresenta à DGAL pedido de empréstimo, acompanhado do parecer da CCDR. 2 - No prazo de 5 dias úte -/
theorem Spent_18330 : dateBefore 30 11 2018 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 173-A/2018 art. 10 (corpo): 1 - O FAM fica autorizado a proceder à abertura de uma linha de crédito junto da DGTF, conforme o disposto no n.º 7 do artigo 154.º da Lei n.º 114/2017, de 29 de dezembro, até ao montante de (euro) 10 000 000 (dez milhõe -/
theorem Spent_18331 : dateBefore 30 6 2018 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings