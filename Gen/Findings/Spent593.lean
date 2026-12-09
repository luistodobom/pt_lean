import PtLaw.Basic
import Gen.Acts.S593
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DLR 1/1995/A art. 4 (decreto): Os empréstimos a realizar pelo Governo Regional devem subordinar-se às seguintes condições gerais: a) Serem empréstimos amortizáveis a colocar junto das instituições financeiras, incluindo o Banco de Portugal, ou outras  -/
theorem Spent_21252 : dateBefore 31 12 1995 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 2/1995/A art. 10 (decreto): 1 - Em casos de reconhecida necessidade, sob proposta do secretário regional da tutela e mediante despacho do Secretário Regional das Finanças, Planeamento e Administração Pública, poderão ser constituídos fundos de mane -/
theorem Spent_21253 : dateBefore 31 1 1996 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RAR 8/1995 art. 14 (decreto): 1 - O presente Protocolo ficará aberto à assinatura pelas Partes da INTELSAT; que não sejam a Parte em cujo território está situada a sede, até 20 de Novembro de 1978. 2 - O presente Protocolo está sujeito a ratificação, -/
theorem Spent_21254 : dateBefore 20 11 1978 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings