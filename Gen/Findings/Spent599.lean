import PtLaw.Basic
import Gen.Acts.S599
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 160/1995 art. 5 (decreto): 1 - A sociedade deve declarar, até 31 de Dezembro de 1996, perante as entidades competentes para a liquidação dos emolumentos e encargos legais referidos nos artigos 3.° e 4.°, o cumprimento dos requisitos de que depende -/
theorem Spent_21275 : dateBefore 31 12 1996 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 20/1995 art. 31 (decreto): O presente Acto fica aberto à assinatura de qualquer Estado da União e de qualquer outro Estado representado na conferência diplomática que adoptou o presente Acto. Fica aberto à assinatura até 31 de Outubro de 1979. -/
theorem Spent_21276 : dateBefore 31 10 1979 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings