import PtLaw.Basic
import Gen.Acts.S408
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DR 9/1982 art. 1 (decreto): a) Dos efeitos produzidos pela classificação atribuída, por aplicação do mesmo, no ano de 1981, relativamente ao serviço prestado em 1980; b) Da produção de efeitos dessa classificação, quando os serviços e organismos nã -/
theorem Spent_20637 : dateBefore 31 12 1981 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DR 9/1982 art. 2 (decreto): 1 - O disposto no artigo anterior não prejudica a conclusão dos processos pendentes relativos à classificação a atribuir ao serviço prestado no ano de 1980, ao qual continuará a aplicar-se o Decreto Regulamentar n.º 57/8 -/
theorem Spent_20638 : dateBefore 31 12 1981 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings