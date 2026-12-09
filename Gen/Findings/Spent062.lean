import PtLaw.Basic
import Gen.Acts.S062
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 618/2008 art. 15 (anexo): 1 - Os relatórios de execução referidos na alínea f) do artigo 10.º são apresentados pelo beneficiário à DGV, até 28 de Fevereiro de cada ano, em relação às acções realizadas no ano anterior, que os valida e remete à AG  -/
theorem Spent_18283 : dateBefore 31 3 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 618/2008 art. 22 (anexo): 1 - Consideram-se elegíveis para efeitos de contratação e pagamento as acções constantes do anexo i e validadas pela DGV e que tenham sido realizadas após 1 de Janeiro de 2007. 2 - No caso de alteração do beneficiário, s -/
theorem Spent_18284 : dateBefore 1 1 2007 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 596-B/2008 art. 9 (anexo): 1 - Os apoios previstos assumem a forma de subsídio não reembolsável no valor de 100 % das despesas elegíveis. 2 - O limite máximo anual das despesas elegíveis é de 2,5 % do montante total dos pedidos de apoio contratado -/
theorem Spent_18285 : dateBefore 31 12 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 596-B/2008 art. 19 (anexo): 1 - As despesas efectuadas após 11 de Março de 2008 até à apresentação do pedido de apoio são consideradas elegíveis quando satisfeitas cumulativamente as seguintes condições: a) As acções estejam previstas no Plano de A -/
theorem Spent_18286 : dateBefore 11 3 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 357-A/2008 art. 23 (anexo): Nos pedidos de apoio apresentados até 31 de Agosto de 2011, são elegíveis as despesas das operações anteriores à respectiva apresentação, desde que efectuadas a partir de 1 de Julho de 2010. -/
theorem Spent_18287 : dateBefore 31 8 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 441/2009 art. 16 (decreto): 1 - O pedido de pagamento deve ser formalizado pelo beneficiário, através da apresentação, até ao dia 2 de Setembro de 2010, junto do IFAP, I. P., de modelo próprio, disponível em www.ifap.pt, devidamente preenchido e as -/
theorem Spent_18288 : dateBefore 30 9 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 277-A/2010 art. 19 (decreto): No ano de 2010, o período de candidatura do mês de Abril estabelecido no artigo 13.º é realizado no mês de Maio. -/
theorem Spent_18289 : dateBefore 31 12 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings