import PtLaw.Basic
import Gen.Acts.S229
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 686/1970 art. 2 (decreto): 1. As pensões determinadas de harmonia com o artigo anterior, fixadas com base nos vencimentos que vigoraram no ultramar até 30 de Junho de 1970, são aumentadas, a partir de 1 de Janeiro de 1971, nos seguintes termos, co -/
theorem Spent_19872 : dateBefore 1 1 1971 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 689/1970 art. 38 (decreto): 2. ... 3. ... 4. Até 30 de Junho de 1971 devem estar organizados programas para todas as disciplinas, que serão revistos obrigatòriamente de dois em dois anos, podendo a revisão de qualquer deles ser antecipada pela comp -/
theorem Spent_19873 : dateBefore 30 6 1971 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 33/1971 art. único (decreto): A redução do imposto de camionagem devido pelos transportes de mercadorias licenciados nos termos do disposto nos artigos 42.º e 43.º do Decreto n.º 46066, de 7 de Dezembro de 1964, será, nos anos de 1971 e 1972, de 40 p -/
theorem Spent_19874 : dateBefore 31 12 1971 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings