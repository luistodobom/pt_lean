import PtLaw.Basic
import Gen.Acts.S331
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DN 152/1977 art. 11 (decreto): 1. Os desalojados que estiverem nas condições do artigo 10.º devem enviar à Caixa Nacional de Pensões documento autêntico ou autenticado comprovativo da data de nascimento e indicar o modo e local de pagamento da pensão. -/
theorem Spent_20356 : dateBefore 31 3 1978 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRg 9/1977/M art. 2 (decreto): Até à promulgação de regulamentação regional, o processo a observar para o arranque das plantações ou sementeiras feitas com a violação do artigo 1.º é o que consta dos Decretos-Leis n.os 28039 e 28040, de 14 de Setembro -/
theorem Spent_20357 : dateBefore 14 9 1937 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 288-A/1977 art. 13 (decreto): 1. O disposto no artigo 4.º do presente diploma não é igualmente aplicável à revisão de instrumentos de regulamentação colectiva de trabalho publicados até 31 de Dezembro de 1975 ou em relação aos quais se sobreponham ra -/
theorem Spent_20358 : dateBefore 31 12 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings