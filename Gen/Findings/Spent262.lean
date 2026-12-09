import PtLaw.Basic
import Gen.Acts.S262
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 407/1973 art. 2 (decreto): Consideram-se regularizadas as remunerações dos professores extraordinários feitas até à data por conveniência urgente de serviço, bem como os respectivos abonos, ao abrigo do Decreto-Lei n.º 41645, de 24 de Maio de 1958 -/
theorem Spent_20035 : dateBefore 8 8 1973 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 417/1973 art. 2 (decreto): 1. O pessoal docente dos estabelecimentos de ensino superior, proposto por conveniência urgente de serviço, tem direito à remuneração legal desde o dia da entrada em exercício efectivo de funções, comunicada à Direcção-G -/
theorem Spent_20036 : dateBefore 8 8 1973 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 428/1973 art. 51 (decreto): 2. No caso de informação de serviço de Muito bom durante dois anos consecutivos, o prazo de três anos a que se refere o artigo 22.º do Decreto-Lei n.º 26115, de 23 de Novembro de 1935, é reduzido de um ano. -/
theorem Spent_20037 : dateBefore 23 11 1935 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings