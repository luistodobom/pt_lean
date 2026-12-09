import PtLaw.Basic
import Gen.Acts.S694
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 191/2002 art. 3 (decreto): 1 - Os vinhos licorosos a que se refere o artigo anterior só podem ser comercializados pelos agentes económicos inscritos nas instâncias vitivinícolas se tiverem sido devidamente declarados ao IVP, nos termos do referido -/
theorem Spent_21617 : dateBefore 31 3 2003 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DR 42/2002 art. único (decreto): É revogada a alínea m) do artigo 1.º do Decreto Regulamentar n.º 81/80, de 17 de Dezembro, que concede o exclusivo da exploração de jogos de fortuna e azar na zona de jogo permanente da Figueira da Foz, até 31 de Dezembr -/
theorem Spent_21618 : dateBefore 31 12 2005 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 210/2002 art. 3 (decreto): 1 - O acompanhamento e a avaliação a nível nacional da aplicação do regime remuneratório experimental são efectuados pela Direcção-Geral da Saúde. 2 - A Direcção-Geral da Saúde deve remeter ao Gabinete do Ministro da Saú -/
theorem Spent_21619 : dateBefore 31 12 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings