import PtLaw.Basic
import Gen.Acts.S594
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DLR 1/1995/M art. 31 (decreto): 1 - As receitas depositadas nos cofres da Região até 31 de Março de 1996 que digam respeito a cobranças efectuadas em 1995 poderão excepcionalmente ser consideradas com referência a 31 de Dezembro de 1995. 2 - O disposto -/
theorem Spent_21255 : dateBefore 31 3 1996 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 45/1995 art. 9 (decreto): 1 - Mantém-se em vigor, para as reposições efectuadas nos serviços e organismos já integrados ou que venham a integrar-se no novo regime a que se refere o n.º 1 do artigo 2.º do presente diploma, o disposto no artigo 6.º -/
theorem Spent_21256 : dateBefore 31 12 1995 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 45/1995 art. 16 (decreto): 1 - Para cumprimento das obrigações constantes do Tratado da União Europeia, e com o fim de permitir uma informação consolidada do conjunto do sector público administrativo, as autarquias locais e as Regiões Autónomas de -/
theorem Spent_21257 : dateBefore 31 7 1995 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 45/1995 art. 22 (decreto): É prorrogado até 31 de Dezembro de 1995 o prazo previsto nos artigos 1.º e 5.º do Decreto-Lei n.º 297/87, de 31 de Julho, sendo aplicável a este último o preceituado no n.º 1 do artigo 21.º do Decreto-Lei n.º 427/89, de  -/
theorem Spent_21258 : dateBefore 31 12 1995 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 45/1995 art. 29 (decreto): No ano de 1995 mantém-se suspensa a aplicação da alínea b) do artigo 97.º do Decreto-Lei n.º 519-D1/79, de 29 de Dezembro, pelo que o subsídio poderá ir até 60% dos encargos com remunerações certas e permanentes e segura -/
theorem Spent_21259 : dateBefore 31 12 1995 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DN 11-F/1995 art. 13 (decreto): 1 - Só deverão ser apoiados projectos cuja concretização se verifique até 30 de Setembro de 2000. 2 - Para efeitos administrativos, a concretização do projecto traduzir-se-á na data do último pagamento efectuado pelo ben -/
theorem Spent_21260 : dateBefore 30 9 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings