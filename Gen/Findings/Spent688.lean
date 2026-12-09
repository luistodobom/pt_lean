import PtLaw.Basic
import Gen.Acts.S688
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 37/2002 art. único (decreto): As empreitadas de obras públicas e a aquisição de bens e serviços realizadas no âmbito do programa «Humanização, acesso e atendimento no Serviço Nacional de Saúde», e realizadas para concretizar os seus objectivos, reali -/
theorem Spent_21592 : dateBefore 31 12 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 169/2002 art. 3 (decreto): Podem apresentar candidaturas ao presente Regime os proprietários das embarcações e os tripulantes e trabalhadores de terra afectos às mesmas com residência ou permanência legal em território português à data de 31 de De -/
theorem Spent_21593 : dateBefore 31 12 2001 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DR 16/2002 art. 10 (decreto): Relativamente aos contratos de trabalho, ou acordos de formação, celebrados a partir da entrada em vigor do presente diploma e até 30 de Agosto de 2002, o prazo para o início da formação, previsto no n.º 4 do artigo 4.º, -/
theorem Spent_21594 : dateBefore 30 8 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings