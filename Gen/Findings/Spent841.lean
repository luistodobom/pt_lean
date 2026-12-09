import PtLaw.Basic
import Gen.Acts.S841
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 370/2012 art. 1 (decreto): É aditado à Portaria n.º 104/2012, de 17 de abril, o artigo 1.º-A, com a seguinte redação: "Artigo 1.º-A Redução de períodos de compromisso A título excecional, no ano de 2012, os períodos dos compromissos previstos nas  -/
theorem Spent_22078 : dateBefore 31 12 2012 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RAR 137/2012 art. 21 (decreto): 1 - Um nacional da Croácia é nomeado membro da Comissão, da data da adesão até 31 de Outubro de 2014. O novo membro da Comissão é nomeado pelo Conselho, deliberando por maioria qualificada e de comum acordo com o Preside -/
theorem Spent_22079 : dateBefore 31 10 2014 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings