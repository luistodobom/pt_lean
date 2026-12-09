import PtLaw.Basic
import Gen.Acts.S239
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 489/1971 art. 1 (decreto): É dispensada a publicação no Diário do Governo do mapa do imposto mineiro a que se refere o artigo 2.º do Decreto-Lei n.º 47642, de 15 de Abril de 1967, devendo a Direcção-Geral de Minas e Serviços Geológicos enviar, anu -/
theorem Spent_19901 : dateBefore 15 4 1967 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 489/1971 art. 2 (decreto): (transitório). Fica abrangido pelo artigo anterior o mapa respeitante ao ano de 1970, devendo, no ano de 1971, o prazo referido nesse artigo considerar-se alterado para 10 de Novembro e alterados, respectivamente, para 2 -/
theorem Spent_19902 : dateBefore 31 12 1971 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 498/1971 art. 2 (decreto): 1. Os titulares da autorização a que se refere a base XII da Lei n.º 1947, de 12 de Fevereiro de 1937, submeterão à aprovação do Governo, por intermédio da Direcção-Geral dos Combustíveis, os seus projectos de contrato d -/
theorem Spent_19903 : dateBefore 12 2 1937 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 501/1971 art. 2 (decreto): Em 1971 - 1550000$00. Em 1972 - 1550000$00. 2. Os encargos são suportados pela Direcção-Geral dos Serviços Hidráulicos e pela Comissão Regional de Turismo do Algarve e satisfeitos na seguinte conformidade: (ver documento -/
theorem Spent_19904 : dateBefore 31 12 1972 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings