import PtLaw.Basic
import Gen.Acts.S096
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 43494/1961 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos às obras executadas, por virtude do contrato, mais de 900000$00 no corrente  -/
theorem Spent_18626 : dateBefore 31 12 1962 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 43512/1961 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos às obras executadas, por virtude de contrato, mais de 1582795$80 no corrente -/
theorem Spent_18627 : dateBefore 31 12 1962 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 43517/1961 art. 18 (decreto): § 1.º Durante os meses de Abril e Maio de 1961 a Junta Autónoma poderá cobrar receitas e fazer despesas independentemente do orçamento, considerando-se as despesas simples operações de tesouraria. § 2.º As despesa que ho -/
theorem Spent_18628 : dateBefore 31 3 1961 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 43517/1961 art. 33 (decreto): § 1.º Os lugares do quadro comum da Junta Autónoma poderão ser preenchidos logo que este diploma entre em vigor, exercendo os seus titulares as funções que lhes forem determinadas para se efectuar a transição do regime d -/
theorem Spent_18629 : dateBefore 30 9 1961 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 43518/1961 art. 1 (decreto): Fica a empresa Metropolitano de Lisboa, S. A. R. L., autorizada a emitir em 1961, por uma só vez e até ao montante de 60000000$00, obrigações com as isenções fiscais estabelecidas no § 2.º do artigo 1.º do Decreto-Lei n. -/
theorem Spent_18630 : dateBefore 28 8 1954 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings