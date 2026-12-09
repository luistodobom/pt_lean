import PtLaw.Basic
import Gen.Acts.S226
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 563/1970 art. 1 (decreto): Até à revisão do Decreto-Lei n.º 42454, de 18 de Agosto de 1959, os valores-limites das rendas mensais a observar nas habitações a construir nos termos do artigo 3.º daquele diploma serão fixados pelo Conselho de Ministr -/
theorem Spent_19846 : dateBefore 18 8 1959 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 571/1970 art. 2 (decreto): As pensões determinadas de harmonia com o artigo anterior, fixadas com base nos vencimentos que vigoraram no ultramar até 30 de Junho de 1970 e na metrópole até 31 de Dezembro de 1969, são aumentadas de 20 por cento, a p -/
theorem Spent_19847 : dateBefore 1 8 1970 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings