import PtLaw.Basic
import Gen.Acts.S596
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 346/1995 art. 15 (decreto): 1 - O mestre costeiro pescador pode exercer as funções de mestre de embarcações de pesca até 250 TAB, desde que opere: a) Para as embarcações registadas nos portos do continente: 1) Na área limitada a norte pelo paralelo -/
theorem Spent_21264 : dateBefore 13 3 1995 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 86/1995 art. 2 (decreto): O disposto nos n.os 4 e 5 do artigo 1.º do Decreto-Lei n.º 417/83, de 25 de Novembro, com a redacção que lhe foi dada pelo artigo anterior, vigora até 31 de Dezembro de 1998, data a partir da qual se aplica o regime prev -/
theorem Spent_21265 : dateBefore 31 12 1998 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 13/1995/M art. 12 (decreto): No ano de 1995 a aquisição de veículos com motor destinados ao transporte de pessoas e bens, incluindo ambulâncias, pelos serviços da administração pública regional e pelas pessoas colectivas de utilidade pública adminis -/
theorem Spent_21266 : dateBefore 31 12 1995 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings