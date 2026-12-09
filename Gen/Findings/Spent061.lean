import PtLaw.Basic
import Gen.Acts.S061
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 220-A/2008 art. 4 (corpo): 1 - As actuais secretarias destinadas a assegurar a tramitação do procedimento de injunção de Lisboa e do Porto, criadas pela Portaria n.º 433/99, de 16 de Junho, são extintas, mantendo-se em funcionamento como liquidatá -/
theorem Spent_18278 : dateBefore 31 5 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 220-A/2008 art. 17 (corpo): Até ao dia 31 de Julho de 2008, as estampilhas adquiridas para efeito de pagamentos da taxa de justiça devida pela apresentação do requerimento de injunção, ao abrigo da Portaria n.º 810/2005, de 9 de Setembro, podem ser -/
theorem Spent_18279 : dateBefore 31 7 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 99/2008 art. 27 (corpo): 1 - O disposto na presente portaria produz efeitos desde o dia 1 de Fevereiro de 2008, salvo o disposto no artigo 22.º, que produz efeitos desde o dia 31 de Dezembro de 2007.2 - O regime previsto no artigo 24.º é aplicá -/
theorem Spent_18280 : dateBefore 31 12 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 10/2008 art. 35 (decreto): 1 - A presente portaria aplica-se aos pedidos, dirigidos à Ordem dos Advogados, de nomeação de patrono, defensor e de consulta jurídica realizados após a sua entrada em vigor. 2 - Até ao dia 31 de Agosto de 2008 mantêm-s -/
theorem Spent_18281 : dateBefore 31 8 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 1369-A/2008 art. 3 (decreto): Durante o ano de 2008, as transferências a título de adiantamentos a realizar pelo Fundo têm por finalidade a regularização de dívidas vencidas existentes à data da publicação da presente portaria. -/
theorem Spent_18282 : dateBefore 31 12 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings