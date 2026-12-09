import PtLaw.Basic
import Gen.Acts.S396
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 61/1981 art. 1 (decreto): As vagas de terceiro-oficial actualmente existentes no quadro orgânico do pessoal civil dos Serviços Sociais das Forças Armadas e as que vierem a ocorrer até 31 de Dezembro de 1981 serão preenchidas pelos funcionários qu -/
theorem Spent_20572 : dateBefore 31 12 1981 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 44/1981 art. 1 (decreto): É autorizado o Ministro dos Transportes e Comunicações a celebrar um contrato adicional ao contrato firmado em 2 de Maio de 1978 entre o Ministério dos Transportes e Comunicações e as empresas Kampsax International, A/S, -/
theorem Spent_20573 : dateBefore 2 5 1978 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 23/1981/A art. 8 (decreto): 1 - Os fundos permanentes a constituir no ano de 1981 ficam dispensados da autorização do Secretário Regional das Finanças desde que, em relação ao ano transacto, o responsável pelo fundo seja o mesmo e a importância em  -/
theorem Spent_20574 : dateBefore 31 12 1981 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings