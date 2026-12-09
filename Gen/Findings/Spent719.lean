import PtLaw.Basic
import Gen.Acts.S719
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 216/2004 art. 4 (decreto): Os produtos colocados no mercado antes de 29 de Janeiro de 2005 que não cumpram os requisitos exigidos por este diploma podem ser comercializados até 29 de Janeiro de 2006. -/
theorem Spent_21690 : dateBefore 29 1 2006 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 217-A/2004 art. 1 (decreto): 1 - O prazo previsto no n.º 2 do artigo único do Decreto-Lei n.º 204/2002, de 1 de Outubro, para a aprovação dos planos de ordenamento das áreas protegidas que ainda não disponham de tais planos especiais de ordenamento  -/
theorem Spent_21691 : dateBefore 31 12 2005 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RCM 166/2004 art. 3 (decreto): 1 - A venda directa de referência não é realizada caso o aumento de capital previsto no n.º 1 do artigo 2.º do Decreto-Lei n.º 218-A/2004, de 25 de Outubro, fique sem efeito nos termos do artigo 457.º do Código das Socie -/
theorem Spent_21692 : dateBefore 31 12 2004 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings