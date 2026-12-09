import PtLaw.Basic
import Gen.Acts.S032
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 165/2013 art. 29 (decreto):  publicação, onde se lê «Entidade Gestora de Reservas Estratégicas de Produtos Petrolíferos, E.P.E.», «EGREP, E.P.E.» e «Direção-Geral das Alfândegas e dos Impostos Especiais sobre o Consumo» deve ler-se, respetivamente, -/
theorem Obsolete_23688 : mentionsObsolete a2133 "decreto" "29" " publicação, onde se lê «Entidade Gestora de Reservas Estratégicas de Produtos Petrolíferos, E.P.E.», «EGREP, E.P.E.» e «Direção-Geral das Alfândegas e dos Impostos Especiais sobre o Consumo» deve ler-se, respetivamente, «Entidad " "Direção-Geral das Alfândegas" := by decide +kernel

end PtLaw.Findings