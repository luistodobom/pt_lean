import PtLaw.Basic
import Gen.Acts.S178
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 47565/1967 art. 2 (decreto): Ao abrigo do presente diploma são colocados fora do quadro, na situação de adido, os oficiais, sargentos, praças e o pessoal civil contratado ou assalariado indispensável para activação da base até ao limite dos efectivo -/
theorem Spent_19530 : dateBefore 4 1 1967 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 47568/1967 art. único (decreto): É a Direcção-Geral dos Serviços Hidráulicos autorizada a despender no ano de 1967 a importância de 2800000$00, ou a que se apurar como saldo do contrato, para a execução da empreitada de construção de um troço do cais co -/
theorem Spent_19531 : dateBefore 31 12 1967 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 47578/1967 art. 1 (decreto): É autorizado o Ministro do Ultramar, em nome da província de Timor, a contrair um empréstimo no Banco Nacional Ultramarino, até ao montante de 10000000$00, à taxa de juro de 2,5 por cento ao ano, pagável aos semestres, e -/
theorem Spent_19532 : dateBefore 31 12 1967 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 47582/1967 art. 2 (decreto): Seja qual for o valor dos trabalhos a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos aos mesmos, por virtude do contrato, mais de 338333$30 no corrente ano e -/
theorem Spent_19534 : dateBefore 31 12 1968 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 47588/1967 art. 2 (decreto): Seja qual for o valor dos trabalhos a realizar, não poderá a Comissão de Construções Hospitalares despender com pagamentos relativos à execução do contrato, mais de 7979000$00 em 1967 e 2500000$00, ou o saldo que se apur -/
theorem Spent_19535 : dateBefore 31 12 1968 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 47594/1967 art. 2 (decreto): Os encargos resultantes do mencionado empréstimo constituem despesa obrigatória do Instituto do Café de Angola, que os inscreverá anualmente no seu orçamento privativo até ao montante necessário e respectiva liquidação.  -/
theorem Spent_19536 : dateBefore 18 3 1967 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 47611/1967 art. 284 (decreto): Os verbetes auxiliares remissivos do índice real correspondentes a prédios descritos até 1 de Janeiro de 1960 poderão ser organizados apenas quando for lavrado o primeiro acto de registo respeitante a cada um desses préd -/
theorem Spent_19538 : dateBefore 1 1 1960 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings