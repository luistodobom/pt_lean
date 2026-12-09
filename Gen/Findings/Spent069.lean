import PtLaw.Basic
import Gen.Acts.S069
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 311/2015 art. 34 (decreto): 1 - Mantêm-se válidos os materiais e equipamentos adquiridos em data anterior à entrada em vigor do presente regulamento, desde que certificados pelo ISN. 2 - Os dispositivos aplicáveis às piscinas de uso público devem s -/
theorem Spent_18311 : dateBefore 1 6 2016 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 57/2015 art. 34-A (anexo): 1 - No âmbito das regras do pagamento redistributivo previstas no artigo 41.º do Regulamento (UE) n.º 1307/2013, do Parlamento Europeu e do Conselho, de 17 de dezembro, é concedido aos agricultores um pagamento anual até -/
theorem Spent_18312 : dateBefore 31 12 2022 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 57/2015 art. 35 (anexo): No ano de 2016, excecionalmente, os n.os 5, 6 e 7 do artigo 15.º não são aplicáveis. -/
theorem Spent_18313 : dateBefore 31 12 2016 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 286-A/2016 art. 86 (decreto): 1 - Para o ano apícola de 2017, o período de apresentação de candidaturas inicia-se no dia seguinte à entrada em vigor da presente portaria e tem a duração de 30 dias corridos. 2 - Os prazos previstos no Capítulo VIII da -/
theorem Spent_18314 : dateBefore 1 9 2016 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 302-A/2016 art. 6 (decreto): As informações a comunicar, previstas no artigo 3.º da presente portaria, respeitantes aos anos de 2014 e 2015, devem ser enviadas à AT até 31 de dezembro de 2016, em conformidade com o disposto no n.º 1 do artigo 12.º d -/
theorem Spent_18315 : dateBefore 31 12 2016 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 71/2016 art. 4-A (decreto): O pedido de pagamento dos investimentos efetuados ao abrigo da presente portaria é apresentado até 30 de junho de 2018. -/
theorem Spent_18316 : dateBefore 30 6 2018 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 284/2016 art. 11 (decreto): Até à data de entrada em vigor da presente portaria mantém-se em vigor o Despacho n.º 25/95 do Ministério da Saúde, publicado no Diário da República, 2.ª série, n.º 213, de 14 de setembro de 1995, e, bem assim, a aplicaç -/
theorem Spent_18317 : dateBefore 14 9 1995 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 287/2016 art. 5 (corpo): 1 - A Administração Central do Sistema de Saúde, I. P., a Serviços Partilhados do Ministério da Saúde, E. P. E., e o Instituto de Segurança Social, I. P., devem articular-se de modo a estabelecer as formalidades e os mec -/
theorem Spent_18318 : dateBefore 31 12 2016 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings