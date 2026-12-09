import PtLaw.Basic
import Gen.Acts.S600
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- RCM 76/1995 art. 3 (decreto): 1 - Ao preço a pagar pela venda das acções que resultar do disposto nos artigos anteriores deverá acrescer a importância de 1200000000$00, a título de distribuição antecipada de dividendos respeitantes às acções objecto  -/
theorem Spent_21277 : dateBefore 30 9 1995 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 975/1995 art. 3 (decreto): a) À comercialização de plantas a partir de Outubro de 1996; b) À comercialização de sementes a partir de 1 de Janeiro de 1996; 2 - Até 1 de Outubro de 1998 admite-se a comercialização de sementes e de plantas sem observ -/
theorem Spent_21278 : dateBefore 1 10 1998 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 991/1995 art. 3 (decreto): a) À comercialização de plantas a partir de Outubro de 1996; b) À comercialização de sementes a partir de 1 de Janeiro de 1996. 2 - Até 1 de Outubro de 1998 admite-se a comercialização de sementes e de plantas sem observ -/
theorem Spent_21279 : dateBefore 1 10 1998 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 30/1995 art. 39 (decreto): 1 - O presente Convénio fica sujeito à ratificação, aceitação ou aprovação dos Governos signatários, de acordo com os seus respectivos processos constitucionais. 2 - Exceptuando o disposto no artigo 40.º, os instrumentos -/
theorem Spent_21280 : dateBefore 26 9 1994 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 29/1995 art. único (decreto): A aplicação do artigo 10.º do Código do IRS fica suspensa, em relação aos proprietários dos terrenos incorporados na Base das Lajes, até à conclusão do processo de transmissão dos mesmos para o Estado. Aprovada em 8 de J -/
theorem Spent_21281 : dateBefore 28 7 1995 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings