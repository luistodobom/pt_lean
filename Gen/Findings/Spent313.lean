import PtLaw.Basic
import Gen.Acts.S313
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 524-F/1976 art. 1 (decreto): a) Este montante será entregue nas três parcelas seguintes: 30000 contos até 31 de Dezembro de 1976; 47500 contos em 1977, até 31 de Dezembro; 47500 contos em 1978, até 31 de Dezembro; b) O empréstimo vencerá juros à tax -/
theorem Spent_20297 : dateBefore 30 6 1987 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 524-H/1976 art. 15 (decreto): O presente Acordo entrará em vigor na data da sua assinatura e durará até à materialização dos actos de transferência do departamento do Banco Nacional Ultramarino em Cabo Verde. Feito na Cidade da Praia, ao 15 de Abril  -/
theorem Spent_20298 : dateBefore 15 4 1976 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 528/1976 art. 3 (decreto): 1. O valor de cotação das acções de cada sociedade anónima será o que resultar da média ponderada das cotações máximas e mínimas em cada ano civil, no período compreendido entre 1 de Janeiro de 1964 e 24 de Abril de 1974 -/
theorem Spent_20299 : dateBefore 24 4 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 550-L/1976 art. 16 (decreto): O presente Acordo entrará em vigor na data da sua assinatura e durará até à materialização dos actos de transferência do departamento do Banco Nacional Ultramarino em S. Tomé e Príncipe. Feito em Lisboa, aos 23 de Março  -/
theorem Spent_20300 : dateBefore 23 3 1976 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings