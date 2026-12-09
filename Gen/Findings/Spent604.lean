import PtLaw.Basic
import Gen.Acts.S604
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 283/1995 art. 1 (decreto): 1 - A partir do dia 1 do mês seguinte ao da entrada em vigor do presente diploma, a Caixa Geral de Aposentações (CGA) passa a ser responsável pelo pagamento das pensões de aposentação do pessoal oriundo das extintas corp -/
theorem Spent_21288 : dateBefore 1 5 1989 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 40/1995 art. 6 (decreto): As obras previstas no presente diploma devem iniciar-se até final do corrente ano e ficar concluídas no prazo de dois anos, sendo devolvidos à Confraria de Nossa Senhora do Cabo os imóveis de sua propriedade referidos no -/
theorem Spent_21289 : dateBefore 10 10 1995 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings