import PtLaw.Basic
import Gen.Acts.S378
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 71/1980 art. 89-A (decreto): 1 - Nas 1.ª e 2.ª classes dos quadros a que se refere o n.º 1 do artigo 40.º será aditado ao número de ajudantes determinado segundo a regra do seu n.º 3 o número de vagas suficientes para nelas ficarem incluídos os ajud -/
theorem Spent_20523 : dateBefore 31 12 1979 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DR 10/1980 art. 145 (decreto): c) Importância das despesas de embalagem, armazenagem, seguro e transporte de móveis e bagagens até 4 t ou 25 m3 para os funcionários sem filhos e até 6 t ou 40 m3 para os funcionários com filhos que viajam na sua compan -/
theorem Spent_20524 : dateBefore 12 4 1980 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings