import PtLaw.Basic
import Gen.Acts.S380
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 32/1980 art. 1 (decreto): Sob reserva das disposições contidas no artigo 2.º do presente Protocolo, a Convenção permanecerá em vigor entre as Partes no presente Protocolo até 30 de Junho de 1981. No caso de antes de 30 de Junho de 1981 entrar em  -/
theorem Spent_20527 : dateBefore 30 6 1981 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 32/1980 art. 6 (decreto): O presente Protocolo fica sujeito a ratificação, aceitação, aprovação ou conclusão, por parte de cada Governo signatário, de acordo com as respectivas normas constitucionais ou institucionais. Os instrumentos de ratifica -/
theorem Spent_20528 : dateBefore 22 6 1979 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 8-A/1980 art. 10 (decreto): Durante o ano de 1980, o Governo é autorizado a cobrar as contribuições e impostos constantes dos códigos e demais legislação tributária, com as subsequentes alterações e diplomas complementares em vigor e com as alteraç -/
theorem Spent_20529 : dateBefore 31 12 1980 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 8-A/1980 art. 11 (decreto): Fica o Governo autorizado a criar os seguintes adicionais, os quais constituirão receita exclusiva do Estado: a) 10% sobre o imposto complementar, secção A, respeitante aos rendimentos de 1979; b) 15% sobre o imposto sob -/
theorem Spent_20530 : dateBefore 31 12 1980 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 8-A/1980 art. 35 (decreto): 1 - Durante o ano de 1980, o imposto para o serviço de incêndios será cobrado nos termos dos §§ 1.º a 5.º do artigo 708.º do Código Administrativo. 2 - As percentagens referidas no § 5.º do referido artigo serão transfer -/
theorem Spent_20531 : dateBefore 31 12 1980 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 8-A/1980 art. 39 (decreto): Não são sujeitos a imposto profissional os subsídios de refeição recebidos durante o ano de 1979, até ao limite do quantitativo estabelecido nesse ano para os servidores do Estado. -/
theorem Spent_20532 : dateBefore 31 12 1979 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings