import PtLaw.Basic
import Gen.Acts.S075
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 115-A/2021 art. 22 (decreto): 1 - As candidaturas são analisadas pelo IFAP, I. P., de acordo com os critérios de elegibilidade previstos na presente portaria. 2 - As candidaturas são aprovadas pela Autoridade de Gestão, sob proposta do IFAP, I. P., a -/
theorem Spent_18358 : dateBefore 30 6 2021 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 115-A/2021 art. 23 (decreto): 1 - O pagamento do apoio é efetuado pelo IFAP, I. P., por transferência bancária, até 31 de dezembro de 2021. 2 - Os pagamentos são divulgados no respetivo portal, em www.ifap.pt. -/
theorem Spent_18359 : dateBefore 31 12 2021 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 203/2021 art. 13 (decreto): 1 - Em 2021 pode, excecionalmente, ser efetuado o pagamento do auxílio relativo aos custos incorridos nesse ano, o qual será objeto de acerto em 2022, devendo qualquer pagamento excessivo de auxílio ser devolvido até 1 d -/
theorem Spent_18360 : dateBefore 1 7 2022 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 255-A/2021 art. 8 (corpo): 1 - Até à adaptação das entidades à solução tecnológica prevista no artigo 6.º, e para fins de controlo, monitorização e faturação dos TRAg de uso profissional, são considerados os registos realizados pelas entidades no  -/
theorem Spent_18361 : dateBefore 1 12 2021 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 90/2021 art. 5 (corpo): Sem prejuízo dos contratos de empréstimo já formalizados até à data de entrada em vigor da presente portaria, os empréstimos são formalizados por contrato escrito, em termos a definir pelo IFAP, I. P., celebrado entre as -/
theorem Spent_18362 : dateBefore 30 6 2022 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings