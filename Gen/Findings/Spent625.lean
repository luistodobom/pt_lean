import PtLaw.Basic
import Gen.Acts.S625
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 743/1997 art. 9 (decreto): Durante o ano de 1997, e considerando o actual momento de criação das casas de juventude, as delegações regionais do IPJ poderão apresentar projectos ao Programa FIR. -/
theorem Spent_21370 : dateBefore 31 12 1997 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 15/1997/M art. 4 (decreto): As instituições de crédito, bem como as suas sucursais ou agências já licenciadas no âmbito do Centro Internacional de Negócios da Madeira, devem dar cumprimento ao estipulado na presente lei regional até ao dia 1 de Jan -/
theorem Spent_21372 : dateBefore 1 1 1999 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 239/1997 art. 24 (decreto): 1 - As operações já existentes de armazenagem, tratamento, valorização ou eliminação de resíduos carecem, quando não disponham de licença ou autorização adequada, de autorização pela autoridade competente. 2 - As autoriz -/
theorem Spent_21373 : dateBefore 31 12 1997 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings