import PtLaw.Basic
import Gen.Acts.S232
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 153/1971 art. 1 (decreto): Para permitir a execução de empreendimentos compreendidos no III Plano de Fomento, é a Companhia dos Caminhos de Ferro Portugueses, S. A. R. L., autorizada a emitir, nos anos de 1971 a 1973, por séries, obrigações até ao -/
theorem Spent_19885 : dateBefore 31 12 1971 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings