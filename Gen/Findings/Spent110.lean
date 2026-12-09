import PtLaw.Basic
import Gen.Acts.S110
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 44172/1962 art. 1 (decreto): No ano de 1962, a contar de 1 de Janeiro e até à entrada em vigor do novo Código da Contribuição Industrial, é concedida isenção de contribuição industrial aos grémios da lavoura e suas federações e uniões que limitem as -/
theorem Spent_18785 : dateBefore 31 12 1962 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 44191/1962 art. único (decreto): As verbas anuais atribuídas para pessoal auxiliar das tesourarias da Fazenda Pública junto dos Tribunais Privativos de 1.ª Instância do Contencioso das Contribuições e Impostos de Lisboa e Porto, de harmonia com o artigo -/
theorem Spent_18787 : dateBefore 17 2 1962 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 44193/1962 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos às obras executadas, por virtude do contrato, mais de 1000000$00 no corrente -/
theorem Spent_18788 : dateBefore 31 12 1963 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 44194/1962 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos às obras executadas, por virtude do contrato, mais de 450000$00 no corrente  -/
theorem Spent_18789 : dateBefore 31 12 1964 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 44195/1962 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos às obras executadas, por virtude do contrato, mais de 300000$00 no corrente  -/
theorem Spent_18790 : dateBefore 31 12 1963 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 44199/1962 art. 7 (decreto): Carecem de aprovação da Direcção-Geral dos Hospitais, ouvido o Instituto Nacional de Sangue, todos os regulamentos de concessão de benefícios assistenciais que forem estabelecidos nos hospitais civis, oficiais ou particu -/
theorem Spent_18791 : dateBefore 31 12 1962 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings