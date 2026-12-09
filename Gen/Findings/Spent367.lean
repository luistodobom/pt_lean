import PtLaw.Basic
import Gen.Acts.S367
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 354/1979 art. 9 (decreto): 1 - Os funcionários referidos na alínea b) do n.º 1 do artigo 2.º e na alínea b) do n.º 2 do mesmo artigo passam a exercer funções na acção social escolar nos termos previstos no artigo 2.º do Decreto-Lei n.º 389/78, de  -/
theorem Spent_20497 : dateBefore 30 6 1979 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 41/1979 art. 1 (decreto): Fica o Governo autorizado a emitir um empréstimo interno amortizável, até à importância total de 42 milhões de contos, à taxa de juro que não poderá exceder a taxa básica de desconto do Banco de Portugal. Aprovada em 31  -/
theorem Spent_20498 : dateBefore 5 9 1979 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings