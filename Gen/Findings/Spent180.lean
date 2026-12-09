import PtLaw.Basic
import Gen.Acts.S180
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 47678/1967 art. 401 (decreto): 1. Os actos de registo lavrados por agentes diplomáticos ou consulares portugueses, no estrangeiro, até ao dia 1 de Janeiro de 1968, serão transcritos nos livros da Conservatória dos Registos Centrais, segundo os termos  -/
theorem Spent_19548 : dateBefore 1 1 1968 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 47676/1967 art. 1 (decreto): É aumentado para 380000000$00 o montante do plano de construção de novos liceus a que se referem os Decretos-Leis n.os 41572, de 28 de Março de 1958, 43612, de 21 de Abril de 1961, e 45632, de 31 de Março de 1964, consid -/
theorem Spent_19549 : dateBefore 31 3 1964 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 47679/1967 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos às obras executadas por virtude do contrato mais de 700000$00 no corrente an -/
theorem Spent_19550 : dateBefore 31 12 1968 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 47697/1967 art. 2 (decreto): Seja qual for o valor dos trabalhos a realizar, não poderá a Comissão de Construções Hospitalares despender com pagamentos relativos à execução do contrato mais de 800000$00 em 1967 e 1761790$00, ou o saldo que se apurar -/
theorem Spent_19551 : dateBefore 31 12 1968 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 47710/1967 art. 24 (decreto): Quando as circunstâncias do abastecimento o justificarem, o limite fixado na alínea b) do artigo 3.º do Decreto n.º 36974, de 17 de Julho de 1948, para o teor butiroso do leite alimentar, poderá ser alterado até ao mínim -/
theorem Spent_19552 : dateBefore 17 7 1948 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 47710/1967 art. 32 (decreto): Sempre que a violação das normas deste diploma constitua infracção disciplinar contra a economia nacional, serão aplicadas, pelos organismos competentes, as sanções disciplinares estabelecidas no artigo 48.º do Decreto-L -/
theorem Spent_19553 : dateBefore 24 7 1957 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 47715/1967 art. 2 (decreto): Seja qual for o valor dos fornecimentos a efectuar, não poderá a Direcção-Geral da Aeronáutica Civil despender com pagamentos relativos ao contrato mais de 80000$00 no corrente ano e 143800$00, ou o que se apurar como sa -/
theorem Spent_19554 : dateBefore 31 12 1968 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 47716/1967 art. 2 (decreto): Seja qual for o valor dos estudos a realizar, não poderá o Gabinete de Estudos e Planeamento de Transportes Terrestres despender com pagamentos relativos aos estudos executados, por virtude do contrato, mais de 80000$00  -/
theorem Spent_19555 : dateBefore 31 12 1968 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 47719/1967 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos às obras executadas, por virtude do contrato, mais de 3000000$00 no corrente -/
theorem Spent_19556 : dateBefore 31 12 1968 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 47722/1967 art. 2 (decreto): Seja qual for o valor dos estudos a realizar, não poderá o Gabinete de Estudos e Planeamento de Transportes Terrestres despender com pagamentos relativos aos estudos executados por virtude do contrato mais de 96000$00 no -/
theorem Spent_19557 : dateBefore 31 12 1968 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings