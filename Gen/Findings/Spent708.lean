import PtLaw.Basic
import Gen.Acts.S708
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 46/2003 art. 134 (decreto): O presente Regulamento Geral será posto em execução no dia 1 de Janeiro de 2001 e permanecerá em vigor até ao início da execução dos actos do próximo congresso. E, por ser verdade, os representantes plenipotenciários dos -/
theorem Spent_21652 : dateBefore 1 1 2001 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 256/2003 art. 7 (decreto): Até 31 de Dezembro de 2005, a utilização do sistema de transmissão de facturas ou documentos equivalentes por via electrónica está condicionada a prévia comunicação à Direcção-Geral dos Impostos. -/
theorem Spent_21653 : dateBefore 31 12 2005 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 273/2003 art. 29 (decreto): Até à entrada em vigor do novo Regulamento de Segurança para os Estaleiros da Construção mantêm-se em vigor o Regulamento de Segurança no Trabalho da Construção Civil, aprovado pelo Decreto n.º 41821, de 11 de Agosto de  -/
theorem Spent_21654 : dateBefore 11 8 1958 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 274/2003 art. 8 (decreto): A comercialização das moedas cunhadas ao abrigo do presente diploma legal é feita de acordo com as disposições aplicáveis do Decreto-Lei n.º 178/88, de 19 de Maio, até à publicação do novo regime legal das moedas de cole -/
theorem Spent_21655 : dateBefore 23 10 2003 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings