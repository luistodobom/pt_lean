import PtLaw.Basic
import Gen.Acts.S179
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 22635/1967 art. 8 (decreto):  tribuem para a manutenção do agregado familiar: (ver documento original) Quartel em ..., ... de ... de de 19 ... ... (ver nota c) Confirmamos as declarações prestadas  -/
theorem RepeatedWord_19543 : repeatedWord " tribuem para a manutenção do agregado familiar: (ver documento original) Quartel em ..., ... de ... de de 19 ... ... (ver nota c) Confirmamos as declarações prestadas " "de" := by decide +kernel

end PtLaw.Findings