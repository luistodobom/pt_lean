import PtLaw.Basic
import Gen.Acts.S864
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 258-A/2014 art. 1 (decreto): É reaberta, até final do dia 31 de dezembro de 2014, a pesca dirigida à unidade populacional de imperadores (Beryx spp.) pela frota portuguesa no Atlântico Norte, nas divisões III, IV, VI, VII, VIII, IX, XII e XIV defini -/
theorem Spent_22186 : dateBefore 31 12 2014 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 278/2014 art. único (decreto): A disposição transitória prevista no artigo 7.º da Portaria n.º 426-A/2012, de 28 de dezembro, aplica-se durante o ano de 2015. O Secretário de Estado dos Assuntos Fiscais, [Por delegação de S. Exa. a MEF, Desp. 9783/201 -/
theorem Spent_22187 : dateBefore 31 12 2015 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings