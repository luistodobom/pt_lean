import PtLaw.Basic
import Gen.Acts.S737
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 769/2006 art. 3 (anexo): O regime transitório previsto no artigo 30.º, n.os 2 e 3, do Regulamento da Pesca por Arte de Arrasto, aprovado pela Portaria n.º 1102-E/2000, com as alterações que lhe foram sendo sucessivamente feitas pelas Portarias n -/
theorem Spent_21754 : dateBefore 31 12 2007 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 36/2006/M art. 5 (decreto): 1 - Enquanto não entrarem em vigor as normas regulamentares previstas nos artigos 2.º e 3.º, aplicam-se os regulamentos vigentes a nível nacional. 2 - A Portaria n.º 25/93, publicada no Jornal Oficial da Região Autónoma  -/
theorem Spent_21755 : dateBefore 26 3 1993 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings