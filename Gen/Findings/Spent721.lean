import PtLaw.Basic
import Gen.Acts.S721
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DN 6/2005 art. 1 (decreto): 1 - O presente diploma estabelece o procedimento e os critérios de rateio a aplicar a todas as declarações prévias de intenção de plantar (DPIP) apresentadas ao abrigo do Despacho Normativo n.º 1/2002, de 29 de Novembro, -/
theorem Spent_21697 : dateBefore 15 11 2004 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 22/2005 art. 11 (decreto): 1 - Os detentores de autorizações de colocação no mercado concedidas para produtos fitofarmacêuticos que contenham a substância activa paraquato devem comunicar à Direcção-Geral de Protecção das Culturas (DGPC), até 31 d -/
theorem Spent_21698 : dateBefore 31 3 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 23/2005 art. 1 (decreto): O prazo a que se refere o n.º 2 do artigo 6.º do Decreto-Lei n.º 270/2002, de 2 de Dezembro, é prorrogado até 31 de Dezembro de 2005. -/
theorem Spent_21699 : dateBefore 31 12 2005 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings