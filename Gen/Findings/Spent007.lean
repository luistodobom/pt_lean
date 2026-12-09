import PtLaw.Basic
import Gen.Acts.S007
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 430/1978 art. 1 (corpo): 1 - As empresas que não procederem à reavaliação dos seus bens ao abrigo do Decreto-Lei n.º 126/77, de 2 de Abril, são autorizadas a reavaliar, até 31 de Dezembro de 1979, os elementos do seu activo imobilizado corpóreo  -/
theorem Spent_17555 : dateBefore 31 12 1979 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 430/1978 art. 3 (corpo): 1 - Os valores de aquisição dos bens a reavaliar podem ser actualizados até ao valor que se obtém através da aplicação àqueles valores dos coeficientes de desvalorização monetária constantes da Portaria n.º 15/79, de 10  -/
theorem Spent_17556 : dateBefore 12 2 1966 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 430/1978 art. 5 (corpo): 1 - Os movimentos contabilísticos inerentes à reavaliação são registados a débito e a crédito de uma subconta denominada «Reserva de reavaliação - Decreto-Lei n.º 430/78. 2 - A reserva de reavaliação pode ser utilizada,  -/
theorem Spent_17557 : dateBefore 31 12 1978 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 519-F/1979 art. 96 (corpo): 1 - Este diploma entra em vigor em 1 de Abril de 1980, data até à qual terá de ser publicado o seu regulamento. 2 - Exceptuam-se do disposto no número anterior os artigos 42.º, 43.º, 89.º e 90.º, que entram imediatamente -/
theorem Spent_17558 : dateBefore 1 4 1980 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 191-B/1979 art. 6 (corpo): Até ao fim do 1.º semestre de 1980, o Governo reverá as disposições ainda aplicáveis do Decreto-Lei n.º 24046, de 21 de Junho de 1934, adequando o seu conteúdo aos princípios constantes do Estatuto das Pensões de Sobrevi -/
theorem Spent_17559 : dateBefore 21 6 1934 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 191-A/1979 art. 2 (corpo): 1 - O exercício de funções públicas por aposentados e reformados será objecto de decreto-lei a publicar até 31 de Dezembro de 1979. 2 - Até entrada em vigor do diploma a que se refere o número anterior ficam suspensas as -/
theorem Spent_17560 : dateBefore 31 12 1979 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 110-A/1981 art. 30 (corpo): - 1 - O disposto no capítulo IV é aplicável às situações de acumulação constituídas à data da entrada em vigor do presente diploma, as quais serão confirmadas, extintas ou alteradas até 31 de Julho de 1981, atento o regi -/
theorem Spent_17561 : dateBefore 31 7 1981 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings