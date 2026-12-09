import PtLaw.Basic
import Gen.Acts.S270
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 80/1974 art. único (decreto): Nos termos do n.º 2 do artigo 1.º do Decreto-Lei n.º 79/74, de 2 de Março, é fixada em 600000 contos a importância das obrigações a emitir no ano de 1974 pelo Governador-Geral de Moçambique, ao abrigo do n.º 1 do artigo  -/
theorem Spent_20081 : dateBefore 31 12 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 97/1974 art. único (decreto): 4. Em matéria de impostos, o pessoal da INCM fica sujeito, até 31 de Dezembro de 1975, a 50% da tributação legal, após o que lhe será aplicada integralmente essa tributação. Visto e aprovado em Conselho de Ministros. - M -/
theorem Spent_20082 : dateBefore 31 12 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings