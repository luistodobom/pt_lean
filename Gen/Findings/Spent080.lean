import PtLaw.Basic
import Gen.Acts.S080
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 431/2026 art. 17 (corpo): 1 - Os apoios previstos na presente portaria são concedidos nas condições estabelecidas no Regulamento (UE) n.º 1408/2013 da Comissão, de 18 de dezembro de 2013, na sua redação atual, relativo à aplicação dos artigos 107 -/
theorem Spent_18401 : dateBefore 18 12 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Regimento da Assembleia da República 1/2020 art. 3 (decreto): A Conferência de Líderes aprova até 14 de setembro de 2020 as grelhas de tempos previstas no Regimento. -/
theorem Spent_18402 : dateBefore 14 9 2020 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Regulamento da CMVM 4/2015 art. 20 (decreto): 1 - Os supervisionados requerem o acesso à extranet até 30 de junho de 2016, por correio eletrónico, para o endereço auditores@cmvm.pt, nos termos do Anexo 11. 2 - As EIP ou, quando estas não tenham personalidade jurídic -/
theorem Spent_18403 : dateBefore 30 6 2016 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings