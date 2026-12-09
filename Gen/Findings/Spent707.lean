import PtLaw.Basic
import Gen.Acts.S707
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 209/2003 art. 1 (decreto): O período de vigência do regime remuneratório experimental dos médicos da carreira de clínica geral que exerçam funções nos centros de saúde do Serviço Nacional de Saúde é prorrogado até 31 de Dezembro de 2004. -/
theorem Spent_21651 : dateBefore 31 12 2004 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings