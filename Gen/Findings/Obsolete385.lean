import PtLaw.Basic
import Gen.Acts.S385
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 43/1980 art. 1 (decreto):  á a referida taxa depender do número de cepas que, na globalidade, cada viticultor possui. Deste modo, até 10000 pagará 1$50 por cada pé de videira a legalizar, de 10000 a 20000 pagará 2$00, de 20000 a 40  -/
theorem Obsolete_43291 : mentionsObsolete a136812 "decreto" "1" " á a referida taxa depender do número de cepas que, na globalidade, cada viticultor possui. Deste modo, até 10000 pagará 1$50 por cada pé de videira a legalizar, de 10000 a 20000 pagará 2$00, de 20000 a 40 " "1$50" := by decide +kernel

/-- Portaria 535/1980 art. 2 (decreto):  Em 1980 - 4869000$00. Em 1981 - 12546000$00. 2 - A importância fixada para 1981 será acrescida do sa  -/
theorem Obsolete_43292 : mentionsObsolete a136827 "decreto" "2" " Em 1980 - 4869000$00. Em 1981 - 12546000$00. 2 - A importância fixada para 1981 será acrescida do sa " "0$00" := by decide +kernel

end PtLaw.Findings