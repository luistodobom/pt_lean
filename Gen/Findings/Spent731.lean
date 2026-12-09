import PtLaw.Basic
import Gen.Acts.S731
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 17/2006 art. único (decreto): 1 - Fica o Ministério da Agricultura, do Desenvolvimento Rural e das Pescas, através da Direcção-Geral dos Recursos Florestais, autorizado a proceder a ajuste directo, até aos limites comunitários, na aquisição dos bens  -/
theorem Spent_21740 : dateBefore 31 12 2006 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RCM 19/2006 art. 90 (decreto): 1 - A revisão do PDMP entra em vigor no dia imediato ao da sua publicação no Diário da República, revogando automaticamente o despacho n.º 103-A/92, publicado no Diário da República, 2.ª série, n.º 27, de 2 de Fevereiro  -/
theorem Spent_21741 : dateBefore 2 2 1993 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings