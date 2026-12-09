import PtLaw.Basic
import Gen.Acts.S377
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 46/1980 art. 2 (decreto): Nos processos de acordo de saneamento económico-financeiro, na hipótese de as diversas instituições de crédito não conseguirem acordar entre si a forma de intervenção durante o prazo de trinta dias de que dispõe a comiss -/
theorem Spent_20520 : dateBefore 12 3 1980 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 57/1980 art. 44 (decreto): Será integrado no serviço polivalente, até ao limite das vagas criadas, o pessoal que exercia funções normalmente desempenhadas por pessoal operário em 1 de Janeiro de 1979, devendo tal situação ser comprovada pelo respe -/
theorem Spent_20521 : dateBefore 1 1 1979 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 3/1980 art. 5 (decreto): Os requerimentos solicitando a declaração de viabilização entrados no Governo Regional até à data prevista no artigo 26.º do Decreto Regional n.º 6/79/M não são prejudicados face à presente regulamentação. Outras empresa -/
theorem Spent_20522 : dateBefore 30 6 1980 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings