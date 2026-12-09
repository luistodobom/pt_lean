import PtLaw.Basic
import Gen.Acts.S845
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 76/2013 art. 6 (decreto): O Despacho n.º 2849/2009, de 30 de dezembro de 2008, do Presidente da Autoridade Nacional de Proteção Civil, com as alterações introduzidas pelos Despachos n.os 13876/2010, de 24 de agosto e 2613/2011, de 21 de janeiro,  -/
theorem Spent_22094 : dateBefore 31 12 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 82/2013 art. 2 (decreto): A isenção prevista no artigo 3º da Portaria n.º 313/2011 de 28 de dezembro é prorrogada por 3 meses, vigorando até 31 de maio de 2013, podendo ser interrompida em qualquer momento. -/
theorem Spent_22095 : dateBefore 31 5 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 91/2013 art. 3 (decreto): Para efeitos da revisão anual de preços para o ano de 2013, os titulares de autorização de introdução no mercado de medicamentos não genéricos, ou seus representantes, apresentam até 15 de março de 2013, as listagens de  -/
theorem Spent_22096 : dateBefore 31 12 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings