import PtLaw.Basic
import Gen.Acts.S014
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 131/1995 art. 302 (anexo): 1 - Os actos de registo lavrados por agentes diplomáticos e consulares portugueses, no estrangeiro, até ao dia 1 de Janeiro de 1968, são transcritos nos livros da Conservatória dos Registos Centrais, segundo os termos da -/
theorem Spent_17586 : dateBefore 1 1 1968 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 241/1995 art. 5 (corpo): 1 - Decorrido o prazo referido no n.º 2 do artigo 1.º, os membros em exercício do conselho de administração da CN com funções executivas assumem as funções de liquidatários. 2 - A liquidação da CN deve estar encerrada at -/
theorem Spent_17588 : dateBefore 31 12 1995 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 46/1996 art. 6 (corpo): O disposto no presente diploma vigora até 31 de Dezembro de 2000. -/
theorem Spent_17589 : dateBefore 31 12 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 26/1996 art. 9 (decreto): O presente diploma não se aplica, até 23 de Setembro de 1997, às mercadorias em armazém, facturadas ou entregues ao retalhista à data da sua entrada em vigor. -/
theorem Spent_17590 : dateBefore 23 9 1997 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 199/1996 art. 6 (decreto): Sem prejuízo da tributação das respectivas actividades a partir da data da entrada em vigor deste diploma, os sujeitos passivos anteriormente abrangidos pelos n.os 19 e 39 do artigo 9.º do Código do Imposto sobre o Valor -/
theorem Spent_17591 : dateBefore 31 12 1995 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 50/1996 art. 15 (corpo): 1 - As reposições efectuadas nos serviços e organismos já integrados ou que venham a integrar-se no novo regime a que se refere o n.º 1 do artigo 2.º do presente diploma regem-se pelo disposto no artigo 6.º do Decreto-Le -/
theorem Spent_17592 : dateBefore 31 12 1996 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 50/1996 art. 24 (corpo): Durante o ano de 1996, o subsídio previsto na alínea b) do artigo 97.º do Decreto-Lei n.º 519-D1/79, de 29 de Dezembro, poderá ir até 60% dos encargos com remunerações certas e permanentes e segurança social do Laboratór -/
theorem Spent_17593 : dateBefore 31 12 1996 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 50/1996 art. 34 (corpo): É prorrogado, a título excepcional, até 31 de Dezembro de 1996 o prazo previsto nos artigos 1.º e 5.º do Decreto-Lei n.º 297/87, de 31 de Julho, sendo aplicável a este último o preceituado no n.º 1 do artigo 21.º do Decr -/
theorem Spent_17594 : dateBefore 31 12 1996 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings