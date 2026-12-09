import PtLaw.Basic
import Gen.Acts.S395
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 32-A/1981 art. 1 (decreto): 2 - Relativamente aos livros mencionados nas alíneas a) e b) do artigo 133.º, os contribuintes devem escriturar os livros que vinham sendo utilizados até à data em que iniciem a escrituração nos novos livros, nos termos  -/
theorem Spent_20567 : dateBefore 1 1 1981 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 32-A/1981 art. 3 (decreto): Por infracções ao disposto nos artigos 133.º e 133.º-A do Código da Contribuição Industrial, na redacção que lhes foi dada pelo Decreto-Lei n.º 577/80, de 31 de Dezembro, cometidas durante o ano de 1981, só poderão ser l -/
theorem Spent_20568 : dateBefore 31 12 1981 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 2-A/1981/M art. 6 (decreto): A CRR reúne ordinariamente uma vez por mês até ao termo da fase de execução de trabalhos de campo, trimestralmente até à saída dos resultados e extraordinariamente sempre que razões especiais o justifiquem. Aprovado em p -/
theorem Spent_20569 : dateBefore 6 2 1981 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRg 1/1981/M art. 1 (decreto): a) Até 31 de Dezembro de 1983 e até 31 de Dezembro de 1985, os contemplados nos n.os 1 e 2 do artigo 13.º respectivamente; b) Até 31 de Dezembro de 1987, o contemplado no n.º 1 do artigo 14.º -/
theorem Spent_20570 : dateBefore 31 12 1987 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 49/1981 art. único (decreto): É suspensa a aplicação do Decreto-Lei n.º 442/80, de 3 de Outubro, até à entrada em vigor do Decreto-Lei n.º 302/79, de 18 de Agosto, e do Decreto Regulamentar n.º 39/80, de 20 de Agosto, na parte aplicável a cada um dos -/
theorem Spent_20571 : dateBefore 5 3 1981 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings