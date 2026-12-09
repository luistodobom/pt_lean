import PtLaw.Basic
import Gen.Acts.S179
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 47627/1967 art. 4 (decreto): As autorizações para o dispêndio em moeda estrangeira, exigidas pelos artigos 1.º e 2.º do Decreto com força de lei n.º 14611, de 23 de Novembro de 1927, poderão ser concedidas global e antecipadamente, até montantes a f -/
theorem Spent_19539 : dateBefore 23 11 1927 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 47630/1967 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Comissão Administrativa das Novas Instalações para as Forças Armadas despender com pagamentos relativos aos trabalhos executados, por virtude do contrato, mais de  -/
theorem Spent_19540 : dateBefore 31 12 1968 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 47642/1967 art. 12 (decreto): ... 6.º Os rendimentos dos prédios adstritos ao exercício de actividades mineiras ou aquíferas durante o período em que as concessões não se encontrem em regime de lavra activa, quando, por impossibilidade total de explo -/
theorem Spent_19541 : dateBefore 26 2 1937 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 47644/1967 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos às obras executadas, por virtude do contrato, mais de 300000$00 no corrente  -/
theorem Spent_19542 : dateBefore 31 12 1968 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 47646/1967 art. único (decreto): Fica a província de Angola autorizada a subscrever acções, até ao montante de 20000 contos, no aumento de capital de 200000 para 250000 contos da Companhia de Celulose do Ultramar Português, S. A. R. L. Publique-se e cum -/
theorem Spent_19544 : dateBefore 19 4 1967 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 47653/1967 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos às obras executadas, por virtude do contrato, mais de 1000000$00 no corrente -/
theorem Spent_19545 : dateBefore 31 12 1968 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 47657/1967 art. 47 (decreto): Os agentes cuja designação funcional não é alterada pelo presente decreto transitam, sem quaisquer formalidades e sem carecer de nomeação, visto ou posse, para idênticos lugares na nova orgânica do serviço quando present -/
theorem Spent_19546 : dateBefore 27 4 1966 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 47660/1967 art. único (decreto): É prorrogado até ao final do corrente ano o prazo de validade do concurso de promoção à categoria de primeiro-oficial do quadro único do pessoal administrativo a que se referem o artigo 14.º do Decreto-Lei n.º 42593, de  -/
theorem Spent_19547 : dateBefore 29 4 1967 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings