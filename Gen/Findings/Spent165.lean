import PtLaw.Basic
import Gen.Acts.S165
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 46902/1966 art. 2 (decreto): Seja qual for o valor dos trabalhos a realizar, não poderá o conselho administrativo do Secretariado-Geral da Defesa Nacional despender em pagamentos relativos às obras executadas, por virtude do contrato, mais de 130000 -/
theorem Spent_19404 : dateBefore 31 12 1967 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 46915/1966 art. único (decreto): É autorizada a Administração-Geral do Porto de Lisboa a despender no ano de 1966 com o pagamento devido por força do contrato com a firma Trabel - Trabalhos de Engenharia, Lda., para conclusão da empreitada de reconstruç -/
theorem Spent_19405 : dateBefore 31 12 1966 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 46920/1966 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos às obras executadas, por virtude do contrato, mais de 1000000$00 no corrente -/
theorem Spent_19407 : dateBefore 31 12 1967 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 46921/1966 art. 2 (decreto): Os encargos resultantes do mencionado empréstimo constituem despesa preferencial e obrigatória da Câmara Municipal da Beira, que os inscreverá anualmente no seu orçamento até ao montante necessário e respectiva liquidaçã -/
theorem Spent_19408 : dateBefore 24 3 1966 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 46944/1966 art. único (decreto): É a Junta Autónoma dos Portos do Distrito de Angra do Heroísmo autorizada a despender nos anos de 1966 e 1967, respectivamente, as importâncias de 4200000$00 e 149316$90, ou o que se apurar como saldo, com a conclusão da -/
theorem Spent_19409 : dateBefore 31 12 1966 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 46946/1966 art. 2 (decreto): a) Tratando-se de indivíduos que na data considerada tivessem mais de cinco anos de prática profissional, que provem que a exerceram em condições eficientes, mediante atestado passado pelos directores dos estabelecimento -/
theorem Spent_19410 : dateBefore 31 12 1968 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 46951/1966 art. 2 (decreto): O empréstimo vencerá, a contar de 1 de Janeiro de 1966, o juro anual de 3 por cento, pagável nos últimos dias dos meses de Junho e Dezembro de cada ano, até 31 de Dezembro de 1967, e será amortizado em treze anos, a igua -/
theorem Spent_19411 : dateBefore 31 12 1967 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings