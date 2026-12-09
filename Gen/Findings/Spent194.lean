import PtLaw.Basic
import Gen.Acts.S194
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 48402/1968 art. 2 (decreto): Em face do disposto no artigo anterior, e por ter sido já liquidado ao adjudicatário da obra, em 1967, 1525322$90, fica a Direcção-Geral dos Edifícios e Monumentos Nacionais autorizada a despender no corrente ano de 1968 -/
theorem Spent_19690 : dateBefore 31 12 1968 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 48408/1968 art. 2 (decreto): O encargo total com a celebração destes contratos é de 89999807$00 e será liquidado, no ano económico de 1968, pelo capítulo 14.º e artigo 318.º do orçamento dos Encargos Gerais da Nação "Despesa extraordinária - Forças  -/
theorem Spent_19692 : dateBefore 30 5 1968 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 48418/1968 art. 1 (decreto): Os Secretários de Estado do Comércio e da Indústria ficam autorizados a alterar, até cinco dias após a publicação do presente diploma, por despacho conjunto, os contingentes e as condições de importação na metrópole de a -/
theorem Spent_19693 : dateBefore 20 12 1961 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 48428/1968 art. 1 (decreto): Fica a Administração-Geral dos Correios, Telégrafos e Telefones autorizada, nos termos e para os efeitos do artigo 6.º do Decreto-Lei n.º 48234, de 31 de Janeiro de 1968, a celebrar com Construções Civis Jamar, Lda., esc -/
theorem Spent_19694 : dateBefore 31 1 1968 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings