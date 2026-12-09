import PtLaw.Basic
import Gen.Acts.S274
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 295/1974 art. 1 (decreto): 1. O Conselho de Inspecção de Jogos, criado pelo Decreto-Lei n.º 36889, de 29 de Maio de 1948, e regulado pelo Decreto-Lei n.º 585/70, de 26 de Novembro, é transferido para o Ministério da Coordenação Económica, ficando  -/
theorem Spent_20095 : dateBefore 29 5 1948 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 404/1974 art. 2 (decreto): Até final do ano de e 1979 poderão ser admitidos aos concursos para juiz de direito e poderão ser nomeados provisoriamente delegados do procurador da República os cidadãos do sexo feminino que não tenham mais de 45 anos  -/
theorem Spent_20096 : dateBefore 24 6 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 439/1974 art. 709 (decreto): 2. ... 3. A discussão é dirigida pelo presidente. A decisão é tomada por maioria e, no caso de ela não se obter, irá o processo com vista ao adjunto ou adjuntos seguintes, até se alcançarem dois votos conformes. Ministér -/
theorem Spent_20097 : dateBefore 4 7 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings