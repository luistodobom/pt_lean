import PtLaw.Basic
import Gen.Acts.S576
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 315/1993 art. 1 (decreto): Os funcionários e agentes da administração pública central, regional e local, incluindo os institutos públicos nas modalidades de serviços personalizados do Estado e de fundos autónomos, integrados em escalão a que corre -/
theorem Spent_21156 : dateBefore 31 12 1993 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 317/1993 art. 19 (decreto): O quadro de pessoal da DSATA, aprovado pelo Decreto Regulamentar n.º 11/88, de 9 de Março, mantém-se em vigor até à data da entrada em vigor da portaria a que se refere o artigo 14.º do presente diploma. Visto e aprovado -/
theorem Spent_21157 : dateBefore 23 7 1993 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 337/1993 art. 11 (decreto): 1 - ... 2 - ... a) ... b) ... c) ... d) A CNB fica sujeita ao regime de instalação até 31 de Dezembro de 1993. 3 - ... 4 - ... 5 - ... -/
theorem Spent_21158 : dateBefore 31 12 1993 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings