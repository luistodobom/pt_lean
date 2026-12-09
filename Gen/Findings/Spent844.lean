import PtLaw.Basic
import Gen.Acts.S844
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 11/2013 art. 1 (decreto): A presente lei estabelece um regime temporário de pagamento fracionado dos subsídios de Natal e de férias para vigorar durante o ano de 2013. -/
theorem Spent_22088 : dateBefore 31 12 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 11/2013 art. 3 (decreto): 1 - O subsídio de Natal deve ser pago da seguinte forma: a) 50 % até 15 de dezembro de 2013; b) Os restantes 50 % em duodécimos ao longo do ano de 2013. 2 - Constitui contraordenação muito grave a violação do disposto no -/
theorem Spent_22089 : dateBefore 31 12 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 11/2013 art. 6 (decreto): 1 - Durante o ano de 2013, suspende-se a vigência das normas constantes da parte final do n.º 1 do artigo 263.º e do n.º 3 do artigo 264.º do Código do Trabalho, aprovado em anexo à Lei n.º 7/2009, de 12 de fevereiro, al -/
theorem Spent_22090 : dateBefore 31 12 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 18/2013 art. 14 (decreto): Aos emitentes de valores mobiliários representativos de dívida cujo valor nominal unitário seja, pelo menos, de (euro) 50 000 ou de valor equivalente na data de emissão, que já tenham sido admitidos à negociação num merc -/
theorem Spent_22091 : dateBefore 31 12 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 65/2013 art. 1 (decreto): A título excecional, as organizações e associações de organizações de produtores reconhecidas podem apresentar, junto das respetivas Direções Regionais de Agricultura e Pescas ou dos serviços competentes das Regiões Autó -/
theorem Spent_22092 : dateBefore 16 1 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 65/2013 art. 2 (decreto): 1 - A alteração a que se refere o artigo anterior é entregue até ao dia 15 de fevereiro de 2013. 2 - As Direções Regionais de Agricultura e Pescas e os serviços competentes das Regiões Autónomas enviam as comunicações pr -/
theorem Spent_22093 : dateBefore 22 3 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings