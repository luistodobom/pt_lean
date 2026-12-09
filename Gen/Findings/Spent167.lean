import PtLaw.Basic
import Gen.Acts.S167
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 47005/1966 art. 2 (decreto): Seja qual for o valor dos trabalhos a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos aos mesmos, por virtude do contrato, mais de 90312$50 no corrente ano e  -/
theorem Spent_19423 : dateBefore 31 12 1967 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 47020/1966 art. 2 (decreto): Em relação com este artigo pautal e de acordo com o disposto na alínea c) do § 6.º do anexo G à Convenção de Estocolmo, de 4 de Janeiro de 1960, o programa das reduções a efectuar até 30 de Junho de 1972 será o seguinte: -/
theorem Spent_19424 : dateBefore 1 1 1980 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 47025/1966 art. 1 (decreto): 1. Sob reserva das disposições do artigo 2.º, o Acordo é mantido em vigor entre as Partes do presente Protocolo até 31 de Dezembro de 1966. Se entrar em vigor, antes desta data, um novo acordo internacional sobre o açúca -/
theorem Spent_19425 : dateBefore 31 12 1966 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 47032/1966 art. 132 (decreto): Este diploma será obrigatòriamente revisto até 31 de Dezembro de 1968, e todas as modificações que de futuro se fizerem sobre a matéria serão nele mandadas inserir pelo Ministro das Corporações e Previdência Social. -/
theorem Spent_19426 : dateBefore 31 12 1968 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 47036/1966 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos às obras executadas, por virtude do contrato, mais de 900000$00 no corrente  -/
theorem Spent_19427 : dateBefore 31 12 1967 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings