import PtLaw.Basic
import Gen.Acts.S278
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 501/1974 art. 9 (decreto): 1. Os actuais segundos-oficiais das secretarias dos governos civis, com nomeação anterior a 1 de Janeiro de 1970, podem, sob proposta dos respectivos governadores civis, formulada até 30 de Outubro próximo, ser providos, -/
theorem Spent_20123 : dateBefore 1 1 1970 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 501/1974 art. 10 (decreto): 1. Os primeiros-oficiais providos nos lugares a que se refere o artigo 2.º do Decreto-Lei n.º 47935, de 14 de Setembro de 1967, podem, sob proposta dos respectivos governadores civis, formulada até 30 de Outubro próximo, -/
theorem Spent_20124 : dateBefore 1 1 1970 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 651/1974 art. 7 (decreto): 2. A tabela constante do artigo 3.º, bem como o subsídio referido no artigo 4.º, vigoram a partir de 1 de Setembro de 1974. 3. Os aumentos estabelecidos para as actuais remunerações iguais ou superiores a 7500$00 mensais -/
theorem Spent_20125 : dateBefore 1 9 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings