import PtLaw.Basic
import Gen.Acts.S798
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 250-A/2010 art. 3 (decreto): 1 - Os maços de cigarros que tenham aposta a estampilha especial aprovada pelo despacho n.º 17 291/2009, do Secretário de Estado dos Assuntos Fiscais, publicado no Diário da República, 2.ª série, n.º 114, de 28 de Julho  -/
theorem Spent_21962 : dateBefore 31 7 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 48/2010 art. 36 (decreto): 1 - O disposto no n.º 1 do artigo 32.º, relativo à possibilidade de utilização de meios electrónicos em todos os pedidos, comunicações e notificações entre o IMTT, I. P., as entidades gestoras, os centros de inspecção ou -/
theorem Spent_21963 : dateBefore 1 1 2012 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 269/2010 art. único (decreto): O período crítico no âmbito do Sistema de Defesa da Floresta contra Incêndios, no ano de 2010, vigora de 1 de Julho a 15 de Outubro, devendo ser asseguradas medidas especiais de prevenção contra incêndios florestais nest -/
theorem Spent_21964 : dateBefore 31 12 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings