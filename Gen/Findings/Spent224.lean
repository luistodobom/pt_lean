import PtLaw.Basic
import Gen.Acts.S224
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 447/1970 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Junta de Energia Nuclear despender com pagamentos relativos aos trabalhos executados, por virtude do contrato, mais de 800000$00 no corrente ano e 781598$00, ou o  -/
theorem Spent_19837 : dateBefore 31 12 1971 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 454/1970 art. 234 (decreto): Durante um período de três anos, a contar da entrada em vigor do presente Regulamento, o Ministro da Marinha poderá autorizar por despacho as medidas de carácter transitório que lhe sejam propostas pelo comando da Escola -/
theorem Spent_19838 : dateBefore 11 9 1970 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 463/1970 art. 42 (decreto): Aos membros do corpo docente da Universidade que cooperem efectivamente nos trabalhos de investigação do Instituto e que não exerçam qualquer outra actividade remunerada, pública ou particular, poderão ser atribuídos sub -/
theorem Spent_19839 : dateBefore 5 8 1963 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 471/1970 art. 2 (decreto): É autorizado o Hospital de Miguel Bombarda a satisfazer, em conta da verba de despesas de anos económicos findos inscrita no seu actual orçamento privativo, a quantia de 132214$80, respeitante a géneros alimentícios e me -/
theorem Spent_19840 : dateBefore 31 12 1969 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings