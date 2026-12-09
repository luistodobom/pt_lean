import PtLaw.Basic
import Gen.Acts.S311
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 438/1976 art. 7 (decreto): 3. Até final do ano corrente, porém, os encargos emergentes da publicação do presente diploma serão suportados nos termos do n.º 2 do artigo 11.º do Decreto-Lei n.º 117-D/76, de 10 de Fevereiro. José Baptista Pinheiro de -/
theorem Spent_20284 : dateBefore 22 5 1976 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 457/1976 art. 3 (decreto): A condição prevista na alínea b) do n.º 2 do artigo 78.º do Decreto-Lei n.º 176/71, de 30 de Abril (E. O. E.), é, para os oficiais que a tenham obtido até 20 de Novembro de 1974, considerada equivalente à expressa na alí -/
theorem Spent_20285 : dateBefore 20 11 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings