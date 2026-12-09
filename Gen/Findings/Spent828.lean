import PtLaw.Basic
import Gen.Acts.S828
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 115/2011 art. 1 (decreto): O artigo 78.º do Decreto-Lei n.º 309/2009, de 23 de Outubro, passa a ter a seguinte redacção: "Artigo 78.º [...] 1 - ... 2 - Sem prejuízo do disposto no artigo 34.º, o prazo para a conclusão dos procedimentos de classifi -/
theorem Spent_22037 : dateBefore 31 12 2012 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 307/2011 art. 1 (decreto): É fixado em (euro) 482,40 o valor médio de construção, por metro quadrado, para efeitos do artigo 39.º do Código do IMI, a vigorar no ano de 2012. -/
theorem Spent_22038 : dateBefore 31 12 2012 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Resolução da Assembleia Legislativa da Região Autónoma dos Açores 27/2011/A art. único (decreto): O relatório final da Comissão Eventual para o Estudo e Elaboração das Propostas Legislativas Necessárias ao Desenvolvimento e Operacionalização da Terceira Revisão do Estatuto Político-Administrativo da Região Autónoma d -/
theorem Spent_22039 : dateBefore 31 5 2012 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 313/2011 art. 3 (decreto): A isenção é conferida até 31 de Dezembro de 2012, podendo ser interrompida em qualquer momento. -/
theorem Spent_22040 : dateBefore 31 12 2012 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 1/2012 art. 1 (decreto): O artigo 44.º da Portaria n.º 419-A/2009, de 17 de abril, alterada pelas Portarias n.os 179/2011, de 2 de maio, e 200/2011, de 20 de maio, passa a ter a seguinte redação: "Artigo 44.º [...] 1 - ... 2 - Independentemente  -/
theorem Spent_22041 : dateBefore 31 12 2012 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 3/2012 art. 1 (decreto): 1 - A presente lei estabelece um regime de renovação extraordinária dos contratos de trabalho a termo certo, celebrados ao abrigo do disposto no Código do Trabalho, aprovado pela Lei n.º 7/2009, de 12 de Fevereiro, que a -/
theorem Spent_22042 : dateBefore 30 6 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 3/2012 art. 2 (decreto): 1 - Podem ser objecto de duas renovações extraordinárias os contratos de trabalho a termo certo que, até 30 de Junho de 2013, atinjam os limites máximos de duração estabelecidos no n.º 1 do artigo 148.º do Código do Trab -/
theorem Spent_22043 : dateBefore 31 12 2014 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings