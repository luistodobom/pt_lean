import PtLaw.Basic
import Gen.Acts.S943
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DLR 30/2021/A art. 12 (decreto): A extinção da SINAGA, S. A., deverá ter lugar até ao dia 31 de dezembro de 2021, podendo este prazo ser prorrogado nos termos legalmente previstos. -/
theorem Spent_22614 : dateBefore 31 12 2021 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 87/2021 art. 22 (decreto): Até à publicação da portaria referida no n.º 1 do artigo 8.º mantêm-se em vigor as restrições ao voo ou operação de UAS constantes dos artigos 5.º a 7.º, bem como das alíneas a) e d) do n.º 1 e dos n.os 3 e 4 do artigo 1 -/
theorem Spent_22615 : dateBefore 14 12 2016 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 220/2021 art. único (decreto): Os coeficientes de desvalorização da moeda a aplicar aos bens e direitos alienados durante o ano de 2021, cujo valor deva ser atualizado nos termos dos artigos 47.º do Código do IRC e 50.º do Código do IRS, para efeitos  -/
theorem Spent_22616 : dateBefore 31 12 2021 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 235-A/2021 art. 3 (decreto): É prorrogado até 31 de dezembro de 2022 o regime transitório aplicável aos abastecimentos realizados em ou para instalações de consumo próprio, previsto no n.º 2 do artigo 14.º-B da Portaria n.º 246-A/2016, de 8 de setem -/
theorem Spent_22617 : dateBefore 31 12 2022 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 92/2021 art. 2 (decreto): O regime do processo extraordinário de viabilização de empresas, previsto nos artigos 6.º a 15.º da Lei n.º 75/2020, de 27 de novembro, vigora até 30 de junho de 2023. -/
theorem Spent_22618 : dateBefore 30 6 2023 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings