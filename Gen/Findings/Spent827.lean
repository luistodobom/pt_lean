import PtLaw.Basic
import Gen.Acts.S827
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 275-C/2011 art. único (decreto): Por força de circunstâncias meteorológicas excepcionais, que o período crítico estabelecido para o ano de 2011, pela Portaria n.º 165/2011, de 19 de Abril, seja prorrogado até 15 de Outubro. O Secretário de Estado das Fl -/
theorem Spent_22032 : dateBefore 31 12 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 52/2011 art. 6 (decreto): 1 - O Governo apresenta à Assembleia da República, juntamente com a proposta de lei do Orçamento do Estado para o ano de 2012, a estratégia e os procedimentos a adoptar no âmbito da lei de enquadramento orçamental. 2 - A -/
theorem Spent_22033 : dateBefore 31 12 2012 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 282/2011 art. único (decreto): Os coeficientes de desvalorização da moeda a aplicar aos bens e direitos alienados durante o ano de 2011, cujo valor deva ser actualizado nos termos dos artigos 47.º do Código do Imposto sobre o Rendimento das Pessoas Co -/
theorem Spent_22034 : dateBefore 31 12 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 286/2011 art. único (decreto): Para projectos eólicos offshore com utilização de plataformas flutuantes, o coeficiente Z é 16,7, no caso de centrais de experimentação, com potência de ligação até 2 MW e até ao limite dos primeiros 6 GWh entregues à re -/
theorem Spent_22035 : dateBefore 26 10 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 291/2011 art. 1 (decreto): Os preços da habitação por metro quadrado de área útil a vigorarem durante o ano de 2012 são os seguintes: a) Na zona i - (euro) 767,42; b) Na zona ii - (euro) 670,84; c) Na zona iii - (euro) 607,77. -/
theorem Spent_22036 : dateBefore 31 12 2012 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings