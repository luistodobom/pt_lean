import PtLaw.Basic
import Gen.Acts.S101
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 43739/1961 art. 2 (decreto): Seja qual for o valor dos trabalhos a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos aos trabalhos executados, por virtude do contrato, mais de 200000$00 no  -/
theorem Spent_18671 : dateBefore 31 12 1962 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 43780/1961 art. 1 (decreto): Os indivíduos aprovados em concurso de provas públicas para aspirantes do quadro da Direcção-Geral da Contabilidade Pública constantes da lista já publicada no Diário do Governo e os aspirantes que ocupam vagas no mesmo  -/
theorem Spent_18672 : dateBefore 27 4 1961 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 43789/1961 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos às obras executadas, por virtude do contrato, mais de 250000$00 no corrente  -/
theorem Spent_18673 : dateBefore 31 12 1962 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings