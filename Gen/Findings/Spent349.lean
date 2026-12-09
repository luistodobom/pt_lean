import PtLaw.Basic
import Gen.Acts.S349
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DRg 12/1978/A art. 21 (decreto): As responsabilidades anteriores da Região Autónoma dos Açores, em capital, decorrentes da concessão de avales a operações de crédito, serão tidas em conta para efeitos do limite referido no n.º 1 do artigo 2.º, considera -/
theorem Spent_20418 : dateBefore 24 7 1978 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 485/1978 art. 16 (decreto): III) O disposto no n.º 1 desta portaria não prejudica a prestação do exame pelos candidatos que o requererem até à data da entrada em vigor deste diploma. IV) As dúvidas surgidas na interpretação e aplicação desta portar -/
theorem Spent_20419 : dateBefore 5 7 1978 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings