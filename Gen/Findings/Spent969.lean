import PtLaw.Basic
import Gen.Acts.S969
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 430-A/2023 art. 5 (decreto): Beneficiam do apoio previsto no presente capítulo os agricultores detentores de explorações com efetivo de bovinos de carne e que sejam beneficiários no âmbito de uma candidatura apresentada no ano de 2023 ao prémio por  -/
theorem Spent_22801 : dateBefore 31 12 2023 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 430-A/2023 art. 7 (decreto): Beneficiam do apoio previsto no presente capítulo os agricultores detentores de explorações com um efetivo de ovinos ou caprinos que sejam beneficiários no âmbito de uma candidatura apresentada no ano de 2023 ao prémio p -/
theorem Spent_22802 : dateBefore 31 12 2023 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 430-A/2023 art. 11 (decreto): 1 - O apoio previsto no presente capítulo é calculado com base no número de animais apurado a partir da declaração de existências de abril de 2023, para as categorias e raças elegíveis previstas no artigo 9.º, de acordo  -/
theorem Spent_22803 : dateBefore 31 5 2023 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 430-A/2023 art. 17 (decreto): 1 - O pagamento do apoio é efetuado pelo IFAP, I. P., por transferência bancária, até 31 de janeiro de 2024. 2 - Os pagamentos são divulgados no respetivo portal, em www.ifap.pt. 3 - Os encargos financeiros resultantes d -/
theorem Spent_22804 : dateBefore 31 1 2024 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings