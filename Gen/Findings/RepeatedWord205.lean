import PtLaw.Basic
import Gen.Acts.S205
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 48985/1969 art. 3 (decreto):  á existir nesses escritórios ou instalações. 3. As normas para a escrituração dos Livros de registo de de pedras preciosas e de registo de pedras preciosas em custódi  -/
theorem RepeatedWord_19751 : repeatedWord " á existir nesses escritórios ou instalações. 3. As normas para a escrituração dos Livros de registo de de pedras preciosas e de registo de pedras preciosas em custódi " "de" := by decide +kernel

/-- DL 48997/1969 art. 55 (decreto):  es; c) Fazer executar as resoluções do Governo-Geral e do conselho de administração e superintender na na execução das mesmas; d) Exercer a inspecção superior de todo  -/
theorem RepeatedWord_19752 : repeatedWord " es; c) Fazer executar as resoluções do Governo-Geral e do conselho de administração e superintender na na execução das mesmas; d) Exercer a inspecção superior de todo " "na" := by decide +kernel

end PtLaw.Findings