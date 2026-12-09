import PtLaw.Basic
import Gen.Acts.S336
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 79/1977 art. 66 (decreto):  1. O presidente da câmara será coadjuvado pelos vereadores no exercício da sua comptência e da da própria câmara, podendo incumbi-los de tarefas específicas.   -/
theorem RepeatedWord_20374 : repeatedWord " 1. O presidente da câmara será coadjuvado pelos vereadores no exercício da sua comptência e da da própria câmara, podendo incumbi-los de tarefas específicas.  " "da" := by decide +kernel

end PtLaw.Findings