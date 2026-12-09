import PtLaw.Basic
import Gen.Acts.S980
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 97/2025 art. 3 (decreto): 1 - Mantém-se vigente, no ano de 2025, a componente tarifária acrescida prevista no Decreto-Lei n.º 94/2015, de 29 de maio, na sua redação atual, e a componente tarifária acrescida prevista no Decreto-Lei n.º 16/2017, de -/
theorem Spent_22856 : dateBefore 31 12 2025 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 11/2025/M art. 14 (decreto): 1 - Os fundos de maneio podem ser constituídos por um valor a definir pelos órgãos dirigentes dos serviços e organismos que tenham autorização para aprovar a respetiva despesa, até ao limite máximo de um duodécimo da res -/
theorem Spent_22857 : dateBefore 26 12 2025 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 61/2025 art. 4 (decreto): O artigo 3.º do Decreto-Lei n.º 37-A/2024, de 3 de junho, passa a ter a seguinte redação: «Artigo 3.º [...] 1 - [...] 2 - [...] 3 - Para efeitos do disposto na alínea b) do número anterior, os pedidos de autorização de r -/
theorem Spent_22858 : dateBefore 31 12 2025 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings