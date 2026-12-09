import PtLaw.Basic
import Gen.Acts.S580
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DLR 1/1994/A art. 4 (decreto): Os empréstimos a realizar pelo Governo Regional devem subordinar-se às seguintes condições gerais: a) Serem empréstimos amortizáveis a colocar junto das instituições financeiras, incluindo o Banco de Portugal, ou outras  -/
theorem Spent_21174 : dateBefore 31 12 1994 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 1/1994/A art. 10 (decreto): 1 - Em casos de reconhecida necessidade, sob proposta do secretário regional da tutela e mediante despacho do Secretário Regional das Finanças, Planeamento e Administração Pública, poderão ser constituídos fundos de mane -/
theorem Spent_21175 : dateBefore 31 1 1995 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 30/1994 art. 3 (decreto): O conselho administrativo do Fundo deverá apresentar a conta final até 31 de Maio de 1994. -/
theorem Spent_21176 : dateBefore 31 5 1994 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings