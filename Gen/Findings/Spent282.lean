import PtLaw.Basic
import Gen.Acts.S282
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 12/1974 art. 1 (decreto): São criados em S. Tomé e Príncipe, para subsistirem até 12 de Julho de 1975, o cargo de Alto-Comissário e um Governo de Transição, nos termos e com competência e composição definidos no Acordo de Argel, de 26 de Novembro -/
theorem Spent_20150 : dateBefore 12 7 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 731/1974 art. 2 (decreto): É fixado em 360422 contos o montante máximo dos empréstimos a contrair pelo Fundo de Renovação e de Apetrechamento da Indústria da Pesca até 31 de Dezembro de 1974, aprovados por despacho conjunto dos Ministros das Finan -/
theorem Spent_20151 : dateBefore 31 12 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 735-A/1974 art. 39 (decreto): 2. Este diploma será obrigatoriamente revisto até 31 de Agosto de 1975. -/
theorem Spent_20152 : dateBefore 31 8 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings