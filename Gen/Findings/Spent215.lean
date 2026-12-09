import PtLaw.Basic
import Gen.Acts.S215
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 49491/1969 art. 2 (decreto): O encargo resultante da execução do contrato referido no artigo anterior não poderá, em cada ano, exceder a quantia de 393432$00, processando-se o pagamento durante dez anos, com início no corrente ano de 1969. § único.  -/
theorem Spent_19807 : dateBefore 31 12 1969 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 49500/1969 art. único (decreto): Nos termos do n.º 2 do artigo 1.º do Decreto-Lei n.º 49414, de 24 de Novembro de 1969, é fixada em 200000 contos a importância das obrigações a emitir, no ano de 1969, pelo governador-geral de Angola ao abrigo do n.º 1 d -/
theorem Spent_19808 : dateBefore 31 12 1969 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 31/1970 art. 36 (decreto): 1. As contas anuais serão submetidas à aprovação do Ministro das Corporações e Previdência Social até 30 de Abril do ano seguinte àquele a que respeitam, acompanhadas do parecer da comissão verificadora de contas. 2. A a -/
theorem Spent_19809 : dateBefore 24 11 1938 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings