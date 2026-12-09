import PtLaw.Basic
import Gen.Acts.S774
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 1443/2008 art. 4 (decreto): 1 - O requerimento para pagamento de dívidas é preenchido e entregue por via electrónica, através do sítio do balcão único junto do Ministério das Finanças e da Administração Pública. 2 - Após a submissão do requerimento -/
theorem Spent_21855 : dateBefore 31 1 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 1443/2008 art. 7 (decreto): Os processos de regularização de dívidas associados aos requerimentos recebidos no balcão único no âmbito do Programa de Regularização Extraordinária de Dívidas do Estado são concluídos até 15 de Abril de 2009. O Ministr -/
theorem Spent_21856 : dateBefore 15 4 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 243/2008 art. 10 (decreto): 1 - Para os postos de abastecimento que já iniciaram a exploração da actividade à data da entrada em vigor do presente decreto-lei, autorizada quer a título definitivo ou provisório, o titular dispõe de 15 dias úteis, ap -/
theorem Spent_21857 : dateBefore 31 5 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto lei 247/2088 art. 1 (decreto): O prazo a que se refere o n.º 2 do artigo 6.º do Decreto-Lei n.º 270/2002, de 2 de Dezembro, com a última redacção dada pelo Decreto-Lei n.º 110/2008, de 27 de Junho, é prorrogado até 31 de Dezembro de 2009. -/
theorem Spent_21858 : dateBefore 31 12 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings