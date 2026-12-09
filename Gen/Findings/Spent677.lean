import PtLaw.Basic
import Gen.Acts.S677
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DN 28/2001 art. 9 (anexo): 1 - Compete à RPM a decisão de aceitação ou não das candidaturas apresentadas. 2 - A análise e decisão das candidaturas aos apoios previstos nos respectivos programas será efectuada e comunicada pela RPM até ao dia 15 de -/
theorem Spent_21562 : dateBefore 15 10 2001 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 178/2001 art. 1 (decreto): 1 - É prorrogado, até 31 de Dezembro de 2005, o prazo estabelecido no artigo único do Decreto-Lei n.º 203/95, de 3 de Agosto. 2 - O regime referido no número anterior aplica-se, com as necessárias adaptações, ao patrocín -/
theorem Spent_21563 : dateBefore 31 12 2005 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 179/2001 art. 1 (decreto): O administrador liquidatário da EPPI - Empresa Pública de Parques Industriais, E. P., deverá submeter, até 31 de Maio de 2001, a conta final de liquidação aos Ministros das Finanças e do Equipamento Social, para aprovaçã -/
theorem Spent_21564 : dateBefore 31 5 2001 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings