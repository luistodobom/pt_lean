import PtLaw.Basic
import Gen.Acts.S875
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 176/2015 art. 9 (decreto): 1 - Para efeitos de atribuição de direitos de replantação e de transferência de direitos entre explorações, os pedidos devem ser apresentados até 30 de novembro de 2015. 2 - Os pedidos de emissão de direitos que se encon -/
theorem Spent_22226 : dateBefore 1 1 2016 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 178/2015 art. 2 (decreto): O artigo 73.º-A do Decreto-Lei n.º 29/2006, de 15 de fevereiro, alterado pelos Decretos-Leis n.os 104/2010, de 29 de setembro, 78/2011, de 20 de junho, 75/2012, de 26 de março, 112/2012, de 23 de maio, e 215-A/2012, de 8 -/
theorem Spent_22227 : dateBefore 31 12 2020 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 263-A/2015 art. 5 (decreto): 1 - A paragem é realizada após a entrada em vigor do presente diploma, decorrendo por um período mínimo de 30 dias e máximo de 45 dias seguidos, conforme definido na candidatura, não podendo a data do fim da paragem ocor -/
theorem Spent_22228 : dateBefore 15 11 2015 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings