import PtLaw.Basic
import Gen.Acts.S462
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 258/1985 art. 1 (decreto): Fica o Ministro das Finanças e do Plano, ou em quem delegar, autorizado a aprovar o a celebrar com o INH, nas condições do presente decreto-lei, um contrato de risco de câmbio associado aos empréstimos americanos que ven -/
theorem Spent_20795 : dateBefore 13 2 1985 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 271/1985 art. 9 (decreto): Será descontada na quota atribuída no ano de 1985 ao Ministério da Cultura pelo Despacho Normativo n.º 32-A/85, de 30 de Abril, uma unidade. -/
theorem Spent_20796 : dateBefore 31 12 1985 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 271/1985 art. 11 (decreto): Os encargos resultantes da execução deste diploma durante o ano de 1985 serão satisfeitos por conta da dotação atribuída à Companhia Nacional de Bailado, inscrita no orçamento do Ministério da Cultura. -/
theorem Spent_20797 : dateBefore 31 12 1985 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 271/1985 art. 14 (decreto): Este diploma entra em vigor no dia imediato ao da sua publicação, considerando-se até então prorrogado o regime de instalação de Companhia Nacional de Bailado. Visto e aprovado em Conselho de Ministros de 27 de Junho de  -/
theorem Spent_20798 : dateBefore 8 7 1985 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings