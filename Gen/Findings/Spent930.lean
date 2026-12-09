import PtLaw.Basic
import Gen.Acts.S930
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 56/2020 art. 3 (decreto): O artigo 28.º do Decreto-Lei n.º 23/2019, de 30 de janeiro, na sua redação atual, passa a ter a seguinte redação: «Artigo 28.º [...] 1 - ... 2 - Sem prejuízo do número anterior, todas as competências previstas no present -/
theorem Spent_22512 : dateBefore 31 3 2022 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 19/2020/A art. 2 (decreto): O artigo 10.º do Decreto Regulamentar Regional n.º 21/2014/A, de 10 de outubro, na sua redação atual, passa a ter a seguinte redação: «Artigo 10.º [...] 1 - [...] 2 - [...] 3 - [...] 4 - [...] 5 - [...] 6 - É atribuída u -/
theorem Spent_22513 : dateBefore 31 1 2021 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 201-B/2020 art. 8 (decreto): 1 - O apoio é pago diretamente ao beneficiário constituinte e será efetuado nos termos das normas e dos prazos de pagamento previstos no Comunicado de Vindima, até 31 de dezembro de 2020. 2 - A atribuição do apoio depend -/
theorem Spent_22514 : dateBefore 31 12 2020 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings