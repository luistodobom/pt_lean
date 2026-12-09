import PtLaw.Basic
import Gen.Acts.S848
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 82/2013 art. 9 (decreto):  ação atual. 2 - Para efeitos de republicação, onde se lê: "portaria conjunta», "despacho conjunto», "AICEP», "IAPMEI», "DGAIEC» e "DGCI», deve ler-se: "portaria», "despacho», "AICEP, E.P.E.», "IAPMEI, I.P.»  -/
theorem Obsolete_47882 : mentionsObsolete a254828 "decreto" "9" " ação atual. 2 - Para efeitos de republicação, onde se lê: \"portaria conjunta», \"despacho conjunto», \"AICEP», \"IAPMEI», \"DGAIEC» e \"DGCI», deve ler-se: \"portaria», \"despacho», \"AICEP, E.P.E.», \"IAPMEI, I.P.» " "DGAIEC" := by decide +kernel

end PtLaw.Findings