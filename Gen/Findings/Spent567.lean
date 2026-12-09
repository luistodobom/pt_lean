import PtLaw.Basic
import Gen.Acts.S567
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 80/1993 art. 6 (decreto): A partir da data da entrada em vigor, e até ao limite máximo de 12 meses, podem continuar à venda os medicamentos que não satisfaçam as disposições do presente diploma, desde que cumpram as exigências legais que lhes são -/
theorem Spent_21133 : dateBefore 18 2 1993 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 83/1993 art. 8 (decreto): 1 - Mantêm-se em vigor, para as reposições efectuadas nos serviços e organismos a que se refere o n.º 1 do artigo 2.º do presente diploma, o disposto no artigo 6.º do Decreto-Lei n.º 324/80, de 25 de Agosto. 2 - O montan -/
theorem Spent_21134 : dateBefore 31 12 1993 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 83/1993 art. 24 (decreto): No ano de 1993 mantém-se suspensa a aplicação da alínea b) do artigo 97.º do Decreto-Lei n.º 519-D1/79, de 29 de Dezembro, pelo que o subsídio poderá ir até 60% dos encargos com «Remunerações certas e permanentes» e «Seg -/
theorem Spent_21135 : dateBefore 31 12 1993 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 83/1993 art. 27 (decreto): É prorrogado até 31 de Dezembro de 1993 o prazo previsto nos artigos 1.º e 5.º do Decreto-Lei n.º 297/87, de 31 de Julho, sendo aplicável a este último o preceituado no n.º 1 do artigo 21.º do Decreto-Lei n.º 427/89, de  -/
theorem Spent_21136 : dateBefore 31 12 1993 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings