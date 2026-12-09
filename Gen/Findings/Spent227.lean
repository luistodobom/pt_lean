import PtLaw.Basic
import Gen.Acts.S227
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 593/1970 art. 59 (decreto): O Acordo estará aberto, na sede da Organização das Nações Unidas, até 24 de Dezembro de 1968 inclusive, à assinatura de qualquer governo convidado à Conferência das Nações Unidas sobre o Açúcar de 1968. -/
theorem Spent_19849 : dateBefore 24 12 1968 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 593/1970 art. 60 (decreto): O Acordo estará sujeito à ratificação, aceitação ou aprovação pelos governos signatários em conformidade com o seu processo constitucional. Sob reserva das disposições do artigo 61.º, os instrumentos de ratificação, de a -/
theorem Spent_19850 : dateBefore 31 12 1968 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 601/1970 art. 8 (decreto): Os encargos resultantes deste decreto-lei serão satisfeitos, durante o ano de 1970, pela dotação global atribuída à Junta no Orçamento Geral do Estado, de harmonia com orçamento a aprovar pelo Ministro das Finanças. Vist -/
theorem Spent_19851 : dateBefore 31 12 1970 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 620/1970 art. 19 (decreto): 1. Fica o Governo de Timor autorizado a utilizar no ano de 1971 parte dos saldos de exercícios findos, até ao montante de 7900000$00, na cobertura dos encargos advenientes da execução do Decreto n.º 268/70, de 15 de Junh -/
theorem Spent_19852 : dateBefore 31 12 1971 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 623/1970 art. 7 (decreto): Até ao fim do corrente ano os encargos da Comissão e das delegações permanentes referidas no Decreto-Lei n.º 44301, de 27 de Abril de 1962, continuam a ser suportados pela verba inscrita no orçamento de despesas do Minis -/
theorem Spent_19853 : dateBefore 27 4 1962 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 624/1970 art. único (decreto): É mantido em vigor, no ano de 1971, o imposto extraordinário para a defesa de Angola, o qual se regerá pelas normas dos Decretos n.os 48272, 48444, 48922 e 57/70, respectivamente de 11 de Março e 21 de Junho de 1968, de  -/
theorem Spent_19854 : dateBefore 31 12 1971 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 633/1970 art. 1 (decreto): Os n.os 1.º e 2.º do artigo 1.º e os artigos 3.º, 7.º, 8.º, 9.º, 10.º, 11.º, 12.º e 13.º da tabela de emolumentos consulares, aprovada pelo Decreto-Lei n.º 46641, de 13 de Novembro de 1965, passam a ter a seguinte redacç -/
theorem Spent_19855 : dateBefore 13 11 1965 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings