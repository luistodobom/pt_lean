import PtLaw.Basic
import Gen.Acts.S649
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 41/1999 art. 1 (decreto): 1 - Podem ser praticados, sem quaisquer encargos adicionais, ou penalidades, até 60 dias depois da entrada em vigor da presente lei, os actos em falta nos processos judiciais e procedimentos administrativos que estivesse -/
theorem Spent_21450 : dateBefore 9 7 1998 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 201/1999 art. único (decreto): Para efeitos do disposto no n.º 1 do artigo 9.º do Decreto-Lei n.º 73/99, de 16 de Março, são relevantes as garantias constituídas até ao fim do 3.º mês seguinte ao da entrada em vigor do presente diploma. Visto e aprova -/
theorem Spent_21451 : dateBefore 25 5 1999 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RAR 45/1999 art. 38 (decreto): 1 - O presente Acordo estará aberto à assinatura dos governos convidados para a Conferência das Nações Unidas para a negociação de um acordo destinado a suceder ao Acordo Internacional de 1983 sobre as Madeiras Tropicais -/
theorem Spent_21452 : dateBefore 1 4 1994 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings