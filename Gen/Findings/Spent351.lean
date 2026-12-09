import PtLaw.Basic
import Gen.Acts.S351
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 103/1978 art. 3 (decreto): Os encargos resultantes da execução do disposto no artigo anterior serão satisfeitos nos anos de 1978 e 1979 pela dotação adequada atribuída e a atribuir em despesas gerais do orçamento do Departamento da Força Aérea par -/
theorem Spent_20422 : dateBefore 31 12 1978 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 301/1978 art. 4 (decreto): Ao Centro de Apoio Social de Lisboa aplicar-se-á, até 31 de Janeiro de 1979, o regime de instalação, sendo gerido por uma comissão instaladora, nos termos dos artigos 79.º e seguintes do Decreto-Lei n.º 413/71, de 27 de  -/
theorem Spent_20423 : dateBefore 31 1 1979 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 114/1978 art. 3 (decreto): Os encargos resultantes da execução do disposto no artigo anterior serão satisfeitos nos anos de 1978 e 1979 pela dotação adequada atribuída e a atribuir em despesas gerais do orçamento do Departamento da Força Aérea par -/
theorem Spent_20424 : dateBefore 31 12 1978 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings