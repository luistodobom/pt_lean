import PtLaw.Basic
import Gen.Acts.S944
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 255/2021 art. 3 (decreto): As escolas básicas às quais foi concedida autorização excecional de funcionamento para o 1.º ciclo do ensino básico até ao final do presente ano letivo, num total de 43, são as constantes do anexo ii à presente portaria, -/
theorem Spent_22619 : dateBefore 9 11 2021 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 100-A/2021 art. 4 (decreto): O Hospital de Loures, E. P. E., tem sede na sede da ARSLVT, I. P., até 18 de janeiro de 2022 e, a partir de 19 de janeiro de 2022, no estabelecimento hospitalar correspondente ao Hospital de Loures, no concelho de Loures -/
theorem Spent_22620 : dateBefore 19 1 2022 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 268/2021 art. 27 (decreto): 1 - É revogada a Portaria n.º 1446-C/2001, de 21 de dezembro. 2 - Não obstante o disposto no número anterior, o capítulo iv da Portaria n.º 1446-C/2001, de 21 de dezembro, é aplicável até aos períodos de tributação que s -/
theorem Spent_22621 : dateBefore 1 1 2020 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 269/2021 art. 4 (decreto): 1 - Para efeitos da aplicação das disposições constantes do artigo 3.º da presente portaria, as organizações de produtores devem apresentar um pedido de alteração do programa operacional para o ano em curso à DRAP ou aos -/
theorem Spent_22622 : dateBefore 14 1 2022 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 280/2021 art. 1 (decreto): 1 - A presente portaria procede à manutenção, no ano de 2022, dos países de referência estabelecidos para o ano de 2021, para efeitos de autorização dos preços dos novos medicamentos, bem como para a revisão anual de pre -/
theorem Spent_22623 : dateBefore 31 12 2022 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 280/2021 art. 2 (decreto): 1 - Para efeitos do disposto nos n.os 1 e 5 do artigo 10.º do Decreto-Lei n.º 97/2015, de 1 de junho, com as alterações introduzidas pelo Decreto-Lei n.º 115/2017, de 7 de setembro, os países de referência são Espanha, F -/
theorem Spent_22624 : dateBefore 31 12 2022 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings