import PtLaw.Basic
import Gen.Acts.S541
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DN 23/1991 art. 9 (decreto): 1 - As candidaturas referentes às acções desenvolvidas no ano de 1990 poderão efectuar-se até 28 de Fevereiro de 1991. 2 - Em consequência, os prazos referidos no artigo 8.º consideram-se, para as acções de 1990, dilatad -/
theorem Spent_20995 : dateBefore 28 2 1991 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 72-A/1991 art. 22 (decreto): No ano de 1991 mantém-se suspensa a aplicação da alínea b) do artigo 97.º do Decreto-Lei n.º 519-D1/79, de 29 de Dezembro, pelo que o subsídio poderá ir até 60% dos encargos com remunerações certas e permanentes e Segura -/
theorem Spent_20996 : dateBefore 31 12 1991 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 72-A/1991 art. 24 (decreto): É prorrogado até 31 de Dezembro de 1991 o prazo previsto nos artigos 1.º e 5.º do Decreto-Lei n.º 297/87, de 31 de Julho, sendo aplicável a este último o preceituado no n.º 1 do artigo 21.º do Decreto-Lei n.º 427/89, de  -/
theorem Spent_20997 : dateBefore 31 12 1991 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings