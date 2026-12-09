import PtLaw.Basic
import Gen.Acts.S561
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 186/1992 art. 2 (decreto): 2 - Até ao final de 1992, o apoio técnico e administrativo de que carecem as instituições referidas no n.º 1 do artigo anterior será prestado pelo Instituto Português do Património Arquitectónico e Arqueológico. Visto e  -/
theorem Spent_21105 : dateBefore 12 8 1992 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 26/1992 art. 3 (decreto): 1 - A partir da entrada em vigor do presente diploma, limitam-se os actos e diligências da Alta Autoridade contra a Corrupção no cumprimento das suas atribuições à conclusão dos processos e diligências em curso, os quais -/
theorem Spent_21106 : dateBefore 31 12 1992 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings