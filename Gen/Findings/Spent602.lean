import PtLaw.Basic
import Gen.Acts.S602
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- RCM 85/1995 art. 76 (decreto): Nas situações referidas no número anterior, as intervenções realizadas deverão ter sempre um horizonte de exploração até ao ano 2005, não podendo constituir direitos dos seus proprietários ou usufrutuários as desvantagen -/
theorem Spent_21283 : dateBefore 31 12 2005 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DR 25/1995 art. 3 (decreto): 1 - ... 2 - ... 3 - ... 4 - Durante a vigência do Programa Estratégico de Dinamização e Modernização da Indústria Portuguesa - PEDIP II é criado mais um lugar de subdirector, a extinguir com o fim daquele Programa, a que -/
theorem Spent_21284 : dateBefore 28 8 1995 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings