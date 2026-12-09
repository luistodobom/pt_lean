import PtLaw.Basic
import Gen.Acts.S350
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 100/1978 art. 1 (decreto): É autorizado o Secretário de Estado do Planeamento a celebrar até ao final do ano de 1979 contratos adicionais relativos aos trabalhos acordados com a Empresa Geral de Fomento, nos termos do Decreto n.º 607/76, de 24 de  -/
theorem Spent_20420 : dateBefore 31 12 1979 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 100/1978 art. 2 (decreto): O encargo resultante dos adicionais celebrados durante o ano de 1979 referidos no artigo anterior não poderá exceder os saldos apurados em relação às verbas indicadas no artigo 2.º do Decreto n.º 607/76, de 24 de Julho.  -/
theorem Spent_20421 : dateBefore 31 12 1979 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings