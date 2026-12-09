import PtLaw.Basic
import Gen.Acts.S145
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 45935/1964 art. 17 (decreto):  reboque, nem 1000 kg por outra unidade de transporte. (5) Os objectos e matérias das classes Ia, Ib e e Ic só podem ser transportados em veículos cobertos ou em veí  -/
theorem RepeatedWord_19149 : repeatedWord " reboque, nem 1000 kg por outra unidade de transporte. (5) Os objectos e matérias das classes Ia, Ib e e Ic só podem ser transportados em veículos cobertos ou em veí " "e" := by decide +kernel

end PtLaw.Findings