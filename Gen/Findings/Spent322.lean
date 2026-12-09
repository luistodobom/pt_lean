import PtLaw.Basic
import Gen.Acts.S322
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 937/1976 art. 4 (decreto): Por despacho do Secretário de Estado dos Recursos Hídricos e Saneamento Básico será nomeada uma comissão liquidatária com vista à elaboração dos autos referidos no artigo 3.º, liquidação de quaisquer pagamentos e fecho d -/
theorem Spent_20326 : dateBefore 31 1 1977 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 939/1976 art. 2 (decreto): Em 1976 ... 3200000$00 Em 1977 ... 7766000$00 Em 1978 ... 12014000$00 2. À importância a despender nos anos de 1977 e 1978 acrescerá o saldo que, eventualmente, se apurar no ano anterior. Mário Soares - Henrique Teixeira -/
theorem Spent_20327 : dateBefore 31 12 1977 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 10/1976 art. 4 (decreto): O Governo promoverá a execução do Plano e elaborará o respectivo relatório de execução, o qual será submetido à apreciação da Assembleia da República, acompanhado do parecer do Conselho Nacional do Plano, até 31 de Outub -/
theorem Spent_20328 : dateBefore 31 10 1978 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 6/1977 art. 2 (decreto): O património transferido é reportado, para todos os efeitos, aos valores activos e passivos existentes em 28 de Fevereiro de 1976, embora os apuramentos contabilísticos referentes a esta data possam vir a ser concretizad -/
theorem Spent_20329 : dateBefore 28 2 1976 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 6/1977 art. 14 (decreto): O presente Acordo entrará em vigor na data da sua assinatura e durará até à materialização dos actos de transferência do departamento do Banco Nacional Ultramarino na Guiné-Bissau. Feito em Lisboa, aos 21 de Junho de 197 -/
theorem Spent_20330 : dateBefore 21 6 1976 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 18/1977 art. 1 (decreto): 1. Os comerciantes que, nos termos do Estatuto da Caixa de Previdência dos Comerciantes, aprovado por alvará de 14 de Setembro de 1968, deviam ter sido inscritos nessa Caixa ou que, tendo sido inscritos, apresentem contr -/
theorem Spent_20331 : dateBefore 31 12 1977 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings