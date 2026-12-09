import PtLaw.Basic
import Gen.Acts.S770
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 974/2008 art. 3 (decreto): Os pedidos de regularização de superfícies de vinhas plantadas antes de 1 de Setembro de 1998 devem ser apresentados até 30 de Junho de 2009, nos serviços das direcções regionais de agricultura e pescas, adiante designad -/
theorem Spent_21844 : dateBefore 30 6 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 974/2008 art. 9 (decreto): Compete às DRAP: a) Participar na divulgação da regularização de plantações ilegais; b) Proceder à recepção, análise e controlos administrativos dos pedidos de regularização, de acordo com as regras definidas pelo IVV, I -/
theorem Spent_21845 : dateBefore 30 11 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings