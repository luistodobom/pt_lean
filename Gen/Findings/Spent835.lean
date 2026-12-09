import PtLaw.Basic
import Gen.Acts.S835
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 196/2012 art. único (decreto): O período crítico no âmbito do Sistema de Defesa da Floresta Contra Incêndios, no ano de 2012, vigora de 1 de julho a 30 de setembro, devendo ser asseguradas medidas especiais de prevenção contra incêndios florestais nes -/
theorem Spent_22062 : dateBefore 31 12 2012 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 198/2012 art. 1 (decreto): A título excecional, no ano de 2012, o prazo previsto no n.º 2 do artigo 7.º da Portaria n.º 42/2012, de 10 de fevereiro, para as empresas de seguros remeterem ao IFAP, I. P., a informação relativa aos contratos de segur -/
theorem Spent_22063 : dateBefore 31 12 2012 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings