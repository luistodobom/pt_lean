import PtLaw.Basic
import Gen.Acts.S793
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 323/2009 art. 2 (decreto): O regime de actualização de pensões do regime de protecção social convergente estabelecido no artigo 6.º da Lei n.º 52/2007, de 31 de Agosto, é suspenso durante o ano de 2010, aplicando-se à actualização das pensões da C -/
theorem Spent_21934 : dateBefore 31 12 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 323/2009 art. 5 (decreto): Na actualização dos valores das remunerações registadas a considerar para a determinação da remuneração de referência que serve de base de cálculo às pensões com início durante o ano de 2010, prevista nos n.os 1e 2 do ar -/
theorem Spent_21935 : dateBefore 31 12 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 117/2009 art. 1 (decreto): "Artigo 17.º [...] As taxas para as autarquias locais actualmente existentes são revogadas no dia 30 de Abril de 2010, salvo se, até esta data: a) ... b) ...» -/
theorem Spent_21936 : dateBefore 30 4 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 1459/2009 art. 1 (decreto): As regras sobre a determinação do vencimento de exercício dos conservadores, notários e oficiais dos registos e do notariado fixadas transitoriamente pela Portaria n.º 1448/2001, de 22 de Dezembro, e aplicadas nos anos s -/
theorem Spent_21937 : dateBefore 31 12 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 34/2009/M art. 2 (decreto): 1 - Fica o Governo Regional autorizado, através da Secretaria Regional do Plano e Finanças, a transferir para as autarquias locais e associação de municípios da Região Autónoma da Madeira, os apoios financeiros inscritos -/
theorem Spent_21938 : dateBefore 31 12 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 34/2009/M art. 38 (decreto): As receitas depositadas nos cofres da Região até 31 de Março de 2011 que digam respeito a cobranças efectuadas em 2010 poderão excepcionalmente ser consideradas com referência a 31 de Dezembro de 2010. -/
theorem Spent_21939 : dateBefore 31 3 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 1460-D/2009 art. 1 (decreto): O artigo 1.º da Portaria n.º 1016-A/2008, de 8 de Setembro, alterada pelas Portarias n.os 1551/2008, de 31 de Dezembro, 668/2009, de 19 de Junho, e 1047/2009, de 15 de Setembro, passa a ter a seguinte redacção: "Artigo 1 -/
theorem Spent_21940 : dateBefore 1 1 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 16/2010 art. 1 (decreto): O artigo 1.º da Portaria n.º 1016-A/2008, de 8 de Setembro, alterada pelas Portarias n.os 1551/2008, de 31 de Dezembro, 668/2009, de 19 de Junho, e 1047/2009, de 15 de Setembro, passa a ter a seguinte redacção: "Artigo 1 -/
theorem Spent_21941 : dateBefore 1 1 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings