import PtLaw.Basic
import Gen.Acts.S259
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 260/1973 art. 2 (decreto):  . Nota. - São livres de direitos quando importadas, quer por industriais ou seus agrupamentos, quer por por comerciantes, nos termos a definir por despacho do Secretári  -/
theorem RepeatedWord_20019 : repeatedWord " . Nota. - São livres de direitos quando importadas, quer por industriais ou seus agrupamentos, quer por por comerciantes, nos termos a definir por despacho do Secretári " "por" := by decide +kernel

/-- Decreto 286/1973 art. 1 (decreto):   entidades oficiais devem ser previamente comunicadas ao Instituto Português de Cinema para efeitos de de coordenação, com vista a assegurar-se o melhor aproveitament  -/
theorem RepeatedWord_20023 : repeatedWord "  entidades oficiais devem ser previamente comunicadas ao Instituto Português de Cinema para efeitos de de coordenação, com vista a assegurar-se o melhor aproveitament " "de" := by decide +kernel

end PtLaw.Findings