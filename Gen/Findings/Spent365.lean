import PtLaw.Basic
import Gen.Acts.S365
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 411/1979 art. 30 (decreto): A título excepcional e até ao final do ano de 1980, se se impuser a necessidade para o serviço do preenchimento de alguma vaga do QO, poderá ser dispensada a condição 2), alínea a), do artigo 17.º da presente portaria. -/
theorem Spent_20492 : dateBefore 31 12 1980 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 298/1979 art. 18 (decreto): Até à efectiva entrada em funcionamento do IGB, as funções que lhe são atribuídas neste diploma serão exercidas pelo Banco de Portugal. Visto e aprovado em Conselho de Ministros de 7 de Março de 1979. - Carlos Alberto da -/
theorem Spent_20493 : dateBefore 30 7 1979 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DR 41/1979 art. 2 (decreto): Até à publicação dos decretos regulamentares a que se refere o artigo 3.º e o n.º 1 do artigo 4.º do citado decreto-lei, os métodos de selecção e os sistemas de classificação de serviço serão definidos por despacho do Se -/
theorem Spent_20494 : dateBefore 26 7 1979 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings