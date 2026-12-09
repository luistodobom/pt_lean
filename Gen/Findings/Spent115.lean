import PtLaw.Basic
import Gen.Acts.S115
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 44429/1962 art. 1 (decreto): De harmonia com o disposto no Decreto-Lei n.º 44361, de 23 de Maio de 1962, é autorizada a emissão de um empréstimo interno amortizável, denominado "Empréstimo de 2,5 por cento de 1962 - Província de Angola», até ao mont -/
theorem Spent_18830 : dateBefore 23 5 1962 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 44429/1962 art. 6 (decreto): O empréstimo será amortizado em vinte anuidades iguais pelo valor nominal dos certificados, devendo a primeira amortização dos emitidos durante os anos de 1962, 1963 e 1964 efectuar-se, respectivamente, em 1 de Junho de  -/
theorem Spent_18831 : dateBefore 1 6 1969 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 44442/1962 art. 2 (decreto): Seja qual for o valor das obras a realizar não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos às obras executadas, por virtude do contrato, mais de 500000$00 no corrente a -/
theorem Spent_18832 : dateBefore 31 12 1963 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 44443/1962 art. 5 (decreto): As disposições do presente decreto-lei são aplicáveis desde já ao recrutamento do pessoal docente eventual para o ano escolar de 1961-1962 e consideram-se regularizadas as nomeações e os abonos efectuados até à presente  -/
theorem Spent_18833 : dateBefore 24 5 1958 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 44451/1962 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos às obras executadas, por virtude do contrato, mais de 1075000$00 no corrente -/
theorem Spent_18834 : dateBefore 31 12 1964 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 44465/1962 art. 3 (decreto): Fica o Governo da província de S. Tomé e Príncipe autorizado a abrir um crédito especial da quantia de 127405$30, em adicional à tabela de despesa extraordinária do orçamento geral em vigor, destinado a custear o pagamen -/
theorem Spent_18835 : dateBefore 31 12 1961 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings