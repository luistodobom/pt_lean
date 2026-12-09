import PtLaw.Basic
import Gen.Acts.S547
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 20/1991 art. 2 (decreto): O benefício a que se refere o artigo anterior consistirá num abatimento ao rendimento líquido total até ao limite de 600 contos por ano e por contrato, desde que o valor da renda não exceda 150 contos mensais, consideran -/
theorem Spent_21022 : dateBefore 1 1 1991 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 23/1991 art. 16 (decreto): Relativamente a contra-ordenações ou transgressões fiscais praticadas até 25 de Abril de 1991, inclusive, é perdoado metade do valor das coimas ou multas aplicadas, mas não mais de 500 contos ou, quando cometidas por neg -/
theorem Spent_21023 : dateBefore 25 4 1991 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 251/1991 art. 9 (decreto): Até 31 de Dezembro de 1992, é permitida a utilização de diclorodifluorometano (R 12) como meio frigorigéneo. -/
theorem Spent_21024 : dateBefore 31 12 1992 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings