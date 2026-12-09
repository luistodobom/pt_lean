import PtLaw.Basic
import Gen.Acts.S681
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 1005/2001 art. 4 (anexo): Podem candidatar-se ao concurso os licenciados que reúnam os seguintes requisitos: a) Ter 25 anos de idade ou perfazer 25 anos até 31 de Dezembro de 2001; b) Estar no pleno gozo dos direitos civis e políticos; c) Não ter -/
theorem Spent_21571 : dateBefore 31 12 2001 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 1006/2001 art. 4 (anexo): 1 - Podem candidatar-se ao concurso os licenciados em Direito que reúnam os seguintes requisitos: a) Ter nacionalidade portuguesa e 30 anos de idade ou perfazer 30 anos até 31 de Dezembro de 2001; b) Estar no pleno gozo  -/
theorem Spent_21572 : dateBefore 31 12 2001 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 229/2001 art. 8 (decreto): A assembleia geral da COSTAPOLIS deverá reunir na sua sede social, até ao 30.º dia útil após a publicação do presente diploma, para a eleição dos titulares dos cargos sociais. Visto e aprovado em Conselho de Ministros de -/
theorem Spent_21573 : dateBefore 9 8 2001 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings