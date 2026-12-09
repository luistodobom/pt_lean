import PtLaw.Basic
import Gen.Acts.S152
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 46311/1965 art. 358 (decreto):  zona da sua jurisdição, devendo, no caso de estes postos estarem situados em localidades diferentes da da sede da delegação, solicitar autorização do director da alfâ  -/
theorem RepeatedWord_19234 : repeatedWord " zona da sua jurisdição, devendo, no caso de estes postos estarem situados em localidades diferentes da da sede da delegação, solicitar autorização do director da alfâ " "da" := by decide +kernel

/-- DL 46311/1965 art. 530 (decreto):   ... 50$00 Fora do perímetro da localidade onde funciona a estância aduaneira e até 40 km, cobra-se o o dobro das taxas. Quando o serviço for efectuado a mais de 40  -/
theorem RepeatedWord_19235 : repeatedWord "  ... 50$00 Fora do perímetro da localidade onde funciona a estância aduaneira e até 40 km, cobra-se o o dobro das taxas. Quando o serviço for efectuado a mais de 40 " "o" := by decide +kernel

end PtLaw.Findings