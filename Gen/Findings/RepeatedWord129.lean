import PtLaw.Basic
import Gen.Acts.S129
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 45131/1963 art. 3 (decreto):  00$00 Capítulo 3.º, artigo 600.º, n.º 1) ... 32000$00 Capítulo 6.º, artigo 886.º, n.º 1) - Direcção do do Distrito Escolar de Portalegre ... 2000$00 Capítulo 6.º, art  -/
theorem RepeatedWord_18978 : repeatedWord " 00$00 Capítulo 3.º, artigo 600.º, n.º 1) ... 32000$00 Capítulo 6.º, artigo 886.º, n.º 1) - Direcção do do Distrito Escolar de Portalegre ... 2000$00 Capítulo 6.º, art " "do" := by decide +kernel

/-- Decreto 45131/1963 art. 3 (decreto):  ção do do Distrito Escolar de Portalegre ... 2000$00 Capítulo 6.º, artigo, 836.º, n.º 2) - Direcção do do Distrito Escolar de Portalegre ... 2000$00 ... 386860$00 Min  -/
theorem RepeatedWord_18979 : repeatedWord " ção do do Distrito Escolar de Portalegre ... 2000$00 Capítulo 6.º, artigo, 836.º, n.º 2) - Direcção do do Distrito Escolar de Portalegre ... 2000$00 ... 386860$00 Min " "do" := by decide +kernel

end PtLaw.Findings