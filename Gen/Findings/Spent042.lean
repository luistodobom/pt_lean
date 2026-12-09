import PtLaw.Basic
import Gen.Acts.S042
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 40-A/2026 art. 21 (corpo): 1 - As certidões do registo necessárias para a instrução das candidaturas aos apoios financeiros a atribuir na sequência dos danos verificados estão isentas do pagamento de emolumentos. 2 - A emissão de segunda via de ce -/
theorem Spent_17830 : dateBefore 31 3 2026 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 40-A/2026 art. 25 (corpo): 1 - O trabalho suplementar dos trabalhadores da administração pública central, local e ainda do setor empresarial do Estado e local, decorrente da situação de calamidade decretada pela resolução do Conselho de Ministros  -/
theorem Spent_17831 : dateBefore 30 6 2026 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 97/2026 art. 13 (decreto): 1 - Até 1 de setembro de 2026, são disponibilizadas as adaptações nas plataformas eletrónicas necessárias para aplicação das alterações estabelecidas no presente decreto-lei, designadamente para efeitos de aplicação das  -/
theorem Spent_17832 : dateBefore 1 9 2026 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DR 22-A/1998 art. 3 (decreto): 1 - Os sinais de trânsito que não estejam conformes com a legislação actualmente em vigor mantêm-se válidos até à sua substituição por sinais conformes com o Regulamento aprovado pelo presente diploma, devendo essa subst -/
theorem Spent_17834 : dateBefore 1 1 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings