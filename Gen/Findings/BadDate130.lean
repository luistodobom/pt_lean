import PtLaw.Basic
import Gen.Acts.S130
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 45205/1963 art. 14-E (anexo16): 6. - Faixas de frequências acima de 27500 kHz ... 1342 Resolução n.º 2 relativa à aplicação, entre 1 de Março de 1960 e 31 de Abril de 1961, do procedimento especificado no artigo 10 do Regulamento das radiocomunicações -/
theorem BadDate_17421 : impossibleDate 31 4 1961 := by decide

end PtLaw.Findings