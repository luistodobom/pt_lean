import PtLaw.Basic
import Gen.Acts.S196
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 48532/1968 art. 3 (decreto): ... b) A dar o seu aval, directamente ou por intermédio de institutos nacionais de crédito, até ao montante de 3150000 marcos da Alemanha Ocidental, ao contrato de aquisição de equipamento a realizar entre a mencionada s -/
theorem Spent_19701 : dateBefore 19 8 1968 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 48541/1968 art. 10 (decreto): Durante os anos de 1968 e 1969, todas as alterações orçamentais que se mostrarem necessárias ou convenientes para execução da legislação relativa ao ciclo preparatório do ensino secundário serão efectivadas mediante decr -/
theorem Spent_19702 : dateBefore 31 12 1968 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings