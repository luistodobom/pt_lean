import PtLaw.Basic
import Gen.Acts.S293
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 389/1975 art. 133 (decreto): 1 - ... 2 - ... 3 - O fim de todos os prazos a que se reporta o presente artigo e o artigo 132.º é diferido, para as agências bancárias, até ao dia imediato. Visto e aprovado em Conselho de Ministros. - Vasco dos Santos  -/
theorem Spent_20208 : dateBefore 14 7 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 395/1975 art. único (decreto): A redução do imposto de camionagem devido pelos transportes de mercadorias licenciados nos termos do disposto nos artigos 42.º e 43.º do Decreto n.º 46066, de 7 de Dezembro de 1964, será, nos anos de 1975 e 1976, de 40%  -/
theorem Spent_20209 : dateBefore 31 12 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 407-C/1975 art. 1 (decreto): 2. Os concessionários de coutadas deverão proceder ao arrancamento dos sinais convencionais e à adequada alteração das tabuletas até 1 de Agosto de 1975. 3. Se a sinalização não for retirada ou modificada nos termos do n -/
theorem Spent_20210 : dateBefore 1 8 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 407/1975 art. 7 (decreto): 1. Aos licenciados nos termos do n.º 2 do artigo 1.º será atribuído o respectivo diploma de licenciatura com a data de 30 de Novembro de 1974, desde que tenham concluído até essa data o curso médico-cirúrgico. 2. A todos -/
theorem Spent_20211 : dateBefore 30 11 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings