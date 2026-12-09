import PtLaw.Basic
import Gen.Acts.S726
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DLR 18/2005/A art. 13 (decreto): Beneficiam do regime previsto no presente diploma os promotores que, antes da sua entrada em vigor, tenham solicitado ao departamento do Governo Regional com competência em matéria de turismo apoios financeiros para even -/
theorem Spent_21714 : dateBefore 1 1 2005 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 123/2005 art. 2 (decreto): As requisições, comissões de serviço ou contratos de pessoal especializado que, à data da entrada em vigor do presente diploma, se encontra a prestar serviço na REPER, em Bruxelas, nas categorias de conselheiro técnico p -/
theorem Spent_21715 : dateBefore 31 7 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 14/2005/M art. 30 (decreto): O artigo 47.º do Decreto Legislativo Regional n.º 24/89/M, de 7 de Setembro, com as alterações introduzidas pelos Decretos Legislativos Regionais n.os 2/93/M, de 20 de Fevereiro, 11/94/M, de 28 de Abril, e 10-A/2000/M, d -/
theorem Spent_21716 : dateBefore 31 12 2004 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings