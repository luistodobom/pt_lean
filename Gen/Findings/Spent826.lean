import PtLaw.Basic
import Gen.Acts.S826
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 259/2011 art. 4 (decreto): A presente portaria vigora pelo período de duração das actividades de prospecção, até um máximo de 60 dias, contados a partir de 16 de Julho de 2011. A Ministra da Agricultura, do Mar, do Ambiente e do Ordenamento do Ter -/
theorem Spent_22028 : dateBefore 16 7 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 89/2011 art. 2 (decreto): As primeiras verificações CE efectuadas e os certificados de calibração emitidos até 30 de Junho de 2011, nos termos da Portaria n.º 98/91, de 2 de Fevereiro, mantêm-se válidos. -/
theorem Spent_22029 : dateBefore 30 6 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 260-D/2011 art. 3 (decreto): A presente portaria vigora até ao dia 15 de Setembro de 2011. A Ministra da Agricultura, do Mar, do Ambiente e do Ordenamento do Território, Maria de Assunção Oliveira Cristas Machado da Graça, em 12 de Agosto de 2011. -/
theorem Spent_22030 : dateBefore 15 9 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 261/2011 art. 1 (decreto): É concedida, a título excepcional, para o ano de 2011, uma extensão do período de produção de efeitos do seguro de colheitas para a cultura de tomate para indústria, até 15 de Outubro de 2011. -/
theorem Spent_22031 : dateBefore 31 12 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings