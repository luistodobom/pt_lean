import PtLaw.Basic
import Gen.Acts.S765
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 376/2008 art. 10 (anexo): 1 - São apenas elegíveis as despesas realizadas durante o período de vigência do projecto e que sejam objectivamente indispensáveis à sua concretização, podendo, porém, ser consideradas despesas em curso realizadas entre -/
theorem Spent_21831 : dateBefore 1 1 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings