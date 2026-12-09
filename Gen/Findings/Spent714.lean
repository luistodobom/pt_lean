import PtLaw.Basic
import Gen.Acts.S714
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 106/2004 art. 25 (decreto): Os certificados emitidos antes da entrada em vigor deste diploma mantêm-se válidos até ao fim do seu período de validade. Visto e aprovado em Conselho de Ministros de 24 de Março de 2004. - José Manuel Durão Barroso - Ma -/
theorem Spent_21681 : dateBefore 27 4 2004 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings