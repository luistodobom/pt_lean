import PtLaw.Basic
import Gen.Acts.S134
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 45363/1963 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Junta Autónoma do Porto de Aveiro despender com pagamentos relativos às obras executadas, por virtude do contrato, mais de 172500$00 no corrente ano e 172500$00, o -/
theorem Spent_19025 : dateBefore 31 12 1964 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 45386/1963 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos às obras executadas, por virtude do contrato, mais de 200000$00 no corrente  -/
theorem Spent_19026 : dateBefore 31 12 1964 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 45389/1963 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos às obras executadas mais de 200000$00 no corrente ano, 1367000$00 no ano de  -/
theorem Spent_19027 : dateBefore 31 12 1965 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 45399/1963 art. 7 (decreto): No ano de 1964 os prazos estabelecidos nos artigos 45.º, 47.º e 49.º do código são prorrogados até 20 de Novembro, devendo a cobrança do imposto complementar, secção A, efectuar-se no mês de Dezembro. -/
theorem Spent_19028 : dateBefore 31 12 1964 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 45399/1963 art. 10 (decreto): Os proprietários de acções e obrigações nominativas emitidas por sociedades com sede no continente ou ilhas adjacentes, bem como de acções ao portador registadas nos termos da legislação em vigor, ficam obrigados a comun -/
theorem Spent_19029 : dateBefore 29 2 1964 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 45399/1963 art. 11 (decreto): Até ao dia 29 de Fevereiro de 1964 deverão os proprietários de títulos estrangeiros registados nos termos da legislação em vigor comunicar à respectiva direcção de finanças a sua residência ou sede, quando diferente da q -/
theorem Spent_19030 : dateBefore 29 2 1964 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 45396/1963 art. 30 (decreto): Continuam em vigor no ano de 1964 as isenções de direitos de importação e outras imposições cobradas no despacho aduaneiro, com excepção do imposto do selo, prescritas no artigo 1.º do Decreto n.º 34074, de 1 de Novembro -/
theorem Spent_19031 : dateBefore 31 12 1964 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 45398/1963 art. 1 (decreto): De harmonia com o disposto na alínea h) do n.º 4.º da base III e n.º 2.º da base IV da Lei n.º 2094, de 25 de Novembro de 1958, é autorizada a emissão de um empréstimo externo, amortizável, até ao montante de 15 milhões  -/
theorem Spent_19032 : dateBefore 25 11 1958 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 45398/1963 art. 5 (decreto): O juro das novas promissórias será de 5 1/2 por cento ao ano, pagável aos semestres, em 1 de Janeiro e 1 de Julho. O primeiro pagamento terá lugar em 1 de Janeiro de 1964, sendo devidos juros a partir da data em que se e -/
theorem Spent_19033 : dateBefore 1 1 1964 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 45401/1963 art. 1 (decreto): A amortização dos empréstimos concedidos ao abrigo da Lei n.º 2017, de 25 de Junho de 1946, e legislação complementar e destinados a arborizações florestais ou frutícolas terá início quando o arvoredo entrar em exploraçã -/
theorem Spent_19035 : dateBefore 25 6 1946 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings