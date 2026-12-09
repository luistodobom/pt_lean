import PtLaw.Basic
import Gen.Acts.S014
import Gen.Acts.S053
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 131/1995 art. 272 (anexo): É aplicável ao presente processo, com as necessárias adaptações, o disposto nos artigos 1420.º a 1423.º e 1424.º do Código de Processo Civil. 6 - A decisão dos processos previstos na presente  -/
theorem StaleCodeRef_401 : citesMissing a1045 "anexo" "272" a3679 { act := "Lei 41/2013", art := "1420", sub := "", ctx := "" } := by decide +kernel

/-- DL 131/1995 art. 272 (anexo): É aplicável ao presente processo, com as necessárias adaptações, o disposto nos artigos 1420.º a 1423.º e 1424.º do Código de Processo Civil. 6 - A decisão dos processos previstos na presente  -/
theorem StaleCodeRef_402 : citesMissing a1045 "anexo" "272" a3679 { act := "Lei 41/2013", art := "1423", sub := "", ctx := "" } := by decide +kernel

/-- DL 131/1995 art. 272 (anexo): É aplicável ao presente processo, com as necessárias adaptações, o disposto nos artigos 1420.º a 1423.º e 1424.º do Código de Processo Civil. 6 - A decisão dos processos previstos na presente  -/
theorem StaleCodeRef_403 : citesMissing a1045 "anexo" "272" a3679 { act := "Lei 41/2013", art := "1424", sub := "", ctx := "" } := by decide +kernel

/-- DL 329-A/1995 art. 26 (decreto): s penhoras ordenadas após a entrada em vigor do presente diploma o disposto nos artigos 821.º a 832.º e 837.º-A a 863.º-B do Código de Processo Civil, na redacção daquele emergente. 3 - Nas execuções q -/
theorem StaleCodeRef_404 : citesMissing a1049 "decreto" "26" a3679 { act := "Lei 41/2013", art := "837-A", sub := "", ctx := "" } := by decide +kernel

/-- DL 329-A/1995 art. 26 (decreto): s penhoras ordenadas após a entrada em vigor do presente diploma o disposto nos artigos 821.º a 832.º e 837.º-A a 863.º-B do Código de Processo Civil, na redacção daquele emergente. 3 - Nas execuções q -/
theorem StaleCodeRef_405 : citesMissing a1049 "decreto" "26" a3679 { act := "Lei 41/2013", art := "863-B", sub := "", ctx := "" } := by decide +kernel

/-- DL 329-A/1995 art. 28 (decreto): evista nos números anteriores, adequar o processado nos termos estabelecidos no artigo 265.º-A do Código de Processo Civil, de modo a obstar a que a imediata aplicação da lei -/
theorem StaleCodeRef_406 : citesMissing a1049 "decreto" "28" a3679 { act := "Lei 41/2013", art := "265-A", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings