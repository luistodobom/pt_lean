import PtLaw.Basic
import Gen.Acts.S911
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 317/2018 art. único (decreto): Os coeficientes de desvalorização da moeda a aplicar aos bens e direitos alienados durante o ano de 2018, cujo valor deva ser atualizado nos termos dos artigos 47.º do Código do IRC e 50.º do Código do IRS, para efeitos  -/
theorem Spent_22430 : dateBefore 31 12 2018 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 330-A/2018 art. 1 (decreto): É fixado em (euro) 492,00 o valor médio de construção por metro quadrado, para efeitos do artigo 39.º do Código do Imposto Municipal sobre Imóveis, a vigorar no ano de 2019. -/
theorem Spent_22431 : dateBefore 31 12 2019 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DR 12/2018 art. 2 (decreto): São abrangidos pelo presente decreto regulamentar os pensionistas de invalidez, velhice e sobrevivência do sistema de segurança social e os pensionistas por aposentação, reforma e sobrevivência do regime de proteção soci -/
theorem Spent_22432 : dateBefore 1 1 2019 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 122/2018 art. 2 (decreto): O artigo 3.º do Decreto-Lei n.º 81-C/2017, de 7 de julho, passa a ter a seguinte redação: «Artigo 3.º [...] 1 - As pessoas singulares e coletivas que, à data da entrada em vigor do presente decreto-lei, desenvolviam a at -/
theorem Spent_22433 : dateBefore 31 7 2019 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings