import PtLaw.Basic
import Gen.Acts.S536
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 52/1990 art. 1 (decreto): Fica o Governo autorizado a conceder às empresas que procedam, até 31 de Dezembro de 1993, a actos de cooperação ou de concentração isenção da sisa relativamente à transmissão de imóveis necessários à concentração ou à c -/
theorem Spent_20983 : dateBefore 31 12 1993 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 269/1990 art. 6 (decreto): 1 - O valor inicial do Fundo será constituído por receita originada da alienação de património do Estado afecto ao Ministério da Defesa Nacional. 2 - Os Ministros da Defesa Nacional e das Finanças aprovarão, em portaria  -/
theorem Spent_20984 : dateBefore 30 9 1990 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings