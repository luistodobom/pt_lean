import PtLaw.Basic
import Gen.Acts.S654
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DR 17/1999 art. 1 (decreto): São incorporados no Instituto dos Arquivos Nacionais/Torre do Tombo (IAN/TT) os processos individuais respeitantes ao pessoal da administração do território de Macau que, até 19 de Dezembro de 1999, seja titular de pensõ -/
theorem Spent_21461 : dateBefore 19 12 1999 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 31-A/1999 art. 2 (decreto): 1 - Sem prejuízo do disposto no Decreto n.º 41791, de 8 de Agosto de 1958, as áreas de terreno definidas no quadro B e delimitadas na planta em anexo ao presente diploma - zonas 1A, 1B, 4A1, 4B1 e 4B2 - e que dele fazem  -/
theorem Spent_21462 : dateBefore 8 8 1958 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 136/1999 art. único (decreto): «Artigo 3.º [...] A indemnização por parte do Estado poderá ser reduzida ou excluída tendo em conta a conduta da vítima ou do requerente antes, durante ou após a prática dos factos, as suas relações com o autor ou o seu  -/
theorem Spent_21463 : dateBefore 18 8 1999 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 143/1999 art. 3 (decreto): 1 - Mantém-se em vigor o disposto no n.º 2 do artigo 73.º da Lei n.º 21/85, de 30 de Julho, relativamente ao tempo de serviço prestado no território de Macau até 19 de Dezembro de 1999. 2 - O prazo a que se refere a part -/
theorem Spent_21464 : dateBefore 19 12 1999 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 348-A/1999 art. 6 (decreto): 1 - Só deverão ser apoiados projectos cuja concretização se verifique até 30 de Junho de 2001. 2 - Em casos excepcionais, devidamente fundamentados, o limite estabelecido no n.º 1 poderá ser ultrapassado mediante despach -/
theorem Spent_21465 : dateBefore 30 6 2001 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings