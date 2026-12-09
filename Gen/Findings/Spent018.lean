import PtLaw.Basic
import Gen.Acts.S018
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 236/1999 art. 4 (decreto): A contagem do número de anos das ultrapassagens na promoção, para efeitos da aplicação do artigo 190.º do Estatuto, tem início a 1 de Janeiro do ano subsequente à entrada em vigor do presente diploma, sem prejuízo de os  -/
theorem Spent_17614 : dateBefore 31 12 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 189/2000 art. 26 (decreto): 1 - Até 7 de Dezembro de 2003, a colocação no mercado dos dispositivos médicos abrangidos pelo presente diploma continua a ser feita de acordo com o regime jurídico que lhes era aplicável em 7 de Junho de 2000. 2 - Os di -/
theorem Spent_17615 : dateBefore 7 12 2005 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 273/2000 art. 53 (anexo): Os navios porta-contentores, roll-on/roll-off e ferry-boats que beneficiaram durante o ano 2000 do período transitório de adaptação à tarifação em função da arqueação bruta (GT), relativamente às taxas de uso do porto, d -/
theorem Spent_17616 : dateBefore 31 12 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings