import PtLaw.Basic
import Gen.Acts.S964
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 38-A/2023 art. 2 (decreto): 1 - Estão abrangidas pela presente lei as sanções penais relativas aos ilícitos praticados até às 00:00 horas de 19 de junho de 2023, por pessoas que tenham entre 16 e 30 anos de idade à data da prática do facto, nos ter -/
theorem Spent_22767 : dateBefore 19 6 2023 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 38-A/2023 art. 13 (decreto): No prazo de 60 dias após a entrada em vigor da presente lei, mediante requerimento do arguido ou do Ministério Público ou oficiosamente, consoante a fase processual, procede-se ao reexame dos pressupostos da prisão preve -/
theorem Spent_22768 : dateBefore 19 6 2023 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 254/2023 art. 6 (decreto): 1 - A notificação à Comissão Europeia deve seguir o disposto no n.º 5 da Recomendação (COM/473/EURATOM), de 8 de junho de 2000, dirigida pela Comissão Europeia aos Estados-Membros. 2 - A APA, I. P., reporta os dados corr -/
theorem Spent_22769 : dateBefore 8 6 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 65/2023 art. 3 (decreto): O artigo 7.º do Decreto-Lei n.º 50-A/2022, de 25 de julho, na sua redação atual, passa a ter a seguinte redação: «Artigo 7.º [...] O regime previsto no presente decreto-lei vigora até 30 de setembro de 2023.» -/
theorem Spent_22770 : dateBefore 30 9 2023 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings