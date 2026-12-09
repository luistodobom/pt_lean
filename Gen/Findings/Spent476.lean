import PtLaw.Basic
import Gen.Acts.S476
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 118-B/1986 art. 6 (decreto): 1 - Os movimentos contabilísticos inerentes à reavaliação são registados a débito e a crédito de uma subconta denominada «Reserva de reavaliação - Decreto-Lei n.º 118-B/86». 2 - Exceptuando o caso de dissolução da empres -/
theorem Spent_20837 : dateBefore 31 12 1986 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 16/1986 art. 8 (decreto): São amnistiados os crimes de deserção cometidos até 31 de Dezembro de 1982, desde que os infractores já se tenham apresentado ou tenham sido capturados ou se apresentem ou sejam capturados nos 120 dias subsequentes à ent -/
theorem Spent_20838 : dateBefore 31 12 1982 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 16/1986 art. 13 (decreto): 1 - Relativamente a delitos cometidos antes de 9 de Março de 1986, são perdoados: a) As penas de prisão por dias livres; b) Um ano em todas as penas de prisão, ou um sexto das penas de prisão até oito anos, ou um oitavo  -/
theorem Spent_20839 : dateBefore 9 3 1986 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 140-D/1986 art. 3 (decreto): 1 - Não são devidas as quotizações ou contribuições para o Fundo de Desemprego previstas no Decreto-Lei n.º 45080, de 20 de Junho de 1963, a partir da entrada em vigor deste diploma, salvo as respeitantes a período anter -/
theorem Spent_20840 : dateBefore 20 6 1963 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings