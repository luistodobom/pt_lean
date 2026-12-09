import PtLaw.Basic
import Gen.Acts.S383
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 18/1980 art. 1 (decreto): As áreas abrangidas pelos concelhos de Angra do Heroísmo e Praia da Vitória, na ilha Terceira, Velas e Calheta, na ilha de S. Jorge, e Santa Cruz, na ilha Graciosa, da Região Autónoma dos Açores, afectadas pelo sismo oco -/
theorem Spent_20535 : dateBefore 31 12 1980 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 441/1980 art. 3 (decreto): As alterações constantes desta portaria entram em vigor no dia imediato ao da sua publicação, continuando, no entanto, as actuais comissões administrativas dos serviços centrais e das delegações no exercício de funções a -/
theorem Spent_20536 : dateBefore 10 7 1980 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings