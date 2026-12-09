import PtLaw.Basic
import Gen.Acts.S279
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 550/1974 art. 3 (decreto): Fica suspenso durante um período de seis meses o disposto nos artigos 2.º e 3.º do Decreto-Lei n.º 308/74, de 6 de Julho, e na parte final do artigo 22.º do Decreto-Lei n.º 26115, de 23 de Novembro de 1935, podendo o Min -/
theorem Spent_20126 : dateBefore 23 11 1935 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 598/1974 art. 2 (decreto): O pessoal docente que, até 15 de Novembro do ano corrente, for nomeado para os quadros de estabelecimentos de ensino primário, preparatório ou secundário entrará em exercício nestes já no ano escolar de 1974-1975, consid -/
theorem Spent_20127 : dateBefore 1 10 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings