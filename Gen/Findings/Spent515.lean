import PtLaw.Basic
import Gen.Acts.S515
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DR 3/1989 art. 83 (decreto): 1 - Os proprietários das embarcações de pesca deverão até 30 de Junho de 1989, obter junto da DGP o livrete de actividade das suas embarcações, em conformidade com o disposto no artigo 80.º, sem o qual as mesmas não pode -/
theorem Spent_20933 : dateBefore 30 6 1989 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 37/1989 art. 1 (decreto): 1 - Em representação do Governo, fica o Ministro das Finanças autorizado a dar o seu acordo ao aumento da quota de Portugal no Fundo Africano de Desenvolvimento (FAD) de 27,5 para 41,675 milhões de unidades de conta do F -/
theorem Spent_20934 : dateBefore 31 12 1990 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings