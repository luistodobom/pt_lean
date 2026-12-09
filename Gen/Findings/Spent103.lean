import PtLaw.Basic
import Gen.Acts.S103
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 43845/1961 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos às obras executadas, por virtude do contrato, mais de 6000000$00 no corrente -/
theorem Spent_18684 : dateBefore 31 12 1964 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 43846/1961 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a comissão administrativa das obras da Santa Casa da Misericódia de Lisboa despender com pagamentos relativos às obras executadas, por virtude do contrato, mais de 4 -/
theorem Spent_18685 : dateBefore 31 12 1962 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 43862/1961 art. 42 (decreto): Não se consideram também abrangidas pelas disposições do presente regulamento as aquisições de artigos constantes da lista anexa efectuadas a pronto pagamento, a prestações ou com espera de preço, embora a entrega dos ar -/
theorem Spent_18686 : dateBefore 30 6 1961 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 43870/1961 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos às obras executadas, por virtude do contrato, mais de 300000$00 no corrente  -/
theorem Spent_18687 : dateBefore 31 12 1962 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 43871/1961 art. 2 (decreto): (transitório). Para os investimentos realizados de 1 de Janeiro do corrente ano até à data da entrada em vigor deste diploma o prazo de 30 dias fixado no artigo 6.º do Decreto n.º 40874, com a redacção dada pelo presente -/
theorem Spent_18688 : dateBefore 22 8 1961 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 43888/1961 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos às obras executadas, por virtude do contrato, mais de 150000$00 no corrente  -/
theorem Spent_18689 : dateBefore 31 12 1962 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings