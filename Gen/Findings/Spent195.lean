import PtLaw.Basic
import Gen.Acts.S195
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 48465/1968 art. 2 (decreto): 1º O presente Protocolo estará aberto à assinatura dos governos partes da Convenção em Paris, desde 1 de Janeiro de 1966 até 31 de Dezembro de 1966, inclusive. Esses governos podem tornar-se partes do presente Protocolo: -/
theorem Spent_19695 : dateBefore 31 12 1966 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 48471/1968 art. 17 (decreto): 1. As funções de director dos Serviços Sociais podem ser desempenhadas pelo reitor ou pelo vice-reitor, e as de subdirector por este último quando o director seja o primeiro, em qualquer dos casos mediante prévia autoriz -/
theorem Spent_19696 : dateBefore 21 3 1952 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 48481/1968 art. 2 (decreto): Seja qual for o valor dos trabalhos a executar, não poderá a Direcção-Geral da Aeronáutica Civil despender, com pagamentos relativos ao contrato, mais de 26750000$00 no corrente ano e 38839709$80, ou o que se apurar como -/
theorem Spent_19697 : dateBefore 31 12 1969 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 48487/1968 art. 1 (decreto): Para facultar a execução de empreendimentos compreendidos no III Plano de Fomento, é a Companhia dos Caminhos de Ferro Portugueses, S. A. R. L., autorizada a emitir nos anos de 1968. a 1970, por séries, obrigações até ao -/
theorem Spent_19698 : dateBefore 31 12 1968 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings