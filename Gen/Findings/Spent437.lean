import PtLaw.Basic
import Gen.Acts.S437
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DRR 28/1983/M art. 6 (decreto): O tempo de serviço prestado em órgãos directivos de 1 de Janeiro de 1980 até à entrada em vigor do presente diploma poderá ser bonificado pelo factor 1.2,5, contado para efeitos de progressão nas fases, mas não para efei -/
theorem Spent_20705 : dateBefore 1 1 1980 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 421/1983 art. 12 (decreto): 1 - A aplicação do disposto no presente diploma aos sectores de actividade em que vigoram os regimes especiais de prestação de trabalho previstos nos n.os 2 e 3 do artigo 1.º do Decreto-Lei n.º 409/71, de 27 de Setembro, -/
theorem Spent_20706 : dateBefore 31 3 1984 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 425/1983 art. 63 (decreto): As pessoas colectivas existentes à data da entrada em vigor do presente diploma que até 31 de Dezembro de 1984 não tiverem procedido à sua inscrição no Registo Nacional de Pessoas Colectivas perdem, a partir daquela data -/
theorem Spent_20707 : dateBefore 31 12 1984 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings