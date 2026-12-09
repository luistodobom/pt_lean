import PtLaw.Basic
import Gen.Acts.S812
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 994-A/2010 art. 1 (decreto): Os artigos 3.º e 5.º da Portaria n.º 924-A/2010, de 17 de Setembro, passam a ter a seguinte redacção: "Artigo 3.º [...] Mantém-se em vigor até 31 de Outubro de 2011 a inclusão das associações de antiasmáticos e ou de bro -/
theorem Spent_21983 : dateBefore 31 10 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 106/2010 art. 4 (decreto): 1 - As autorizações de colocação no mercado concedidas a produtos fitofarmacêuticos contendo a substância tolilfluanida caducam a 30 de Novembro de 2010, não sendo concedidas ou renovadas autorizações de produtos fitofar -/
theorem Spent_21984 : dateBefore 31 5 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 106/2010 art. 5 (decreto): As autorizações de colocação no mercado concedidas para produtos fitofarmacêuticos contendo as substâncias activas clotianidina, imidaclopride ou tiametoxame são revistas até 31 de Outubro de 2010, em conformidade com o  -/
theorem Spent_21985 : dateBefore 31 10 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings