import PtLaw.Basic
import Gen.Acts.S429
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 210/1983 art. 19 (decreto): 1 - Os pedidos de ratificação das primeiras delimitações das áreas de desenvolvimento urbano prioritário e de construção prioritária deverão ser apresentados pelos municípios na Direcção-Geral de Planeamento Urbanístico  -/
theorem Spent_20686 : dateBefore 31 5 1984 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 228/1983 art. 3 (decreto): O disposto no artigo 2.º não prejudica a supressão ou substituição de circuitos especiais por carreiras de serviço público ou a sua exactidão com recurso a veículos pertencentes ao Estado, ao IASE ou a quaisquer outras e -/
theorem Spent_20687 : dateBefore 15 9 1983 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings