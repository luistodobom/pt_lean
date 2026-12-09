import PtLaw.Basic
import Gen.Acts.S076
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 180/2022 art. 18 (decreto): 1 - O pagamento do apoio é efetuado pelo IFAP, I. P., por transferência bancária, até 30 de setembro de 2022. 2 - Os pagamentos são divulgados no respetivo portal, em www.ifap.pt. -/
theorem Spent_18363 : dateBefore 30 9 2022 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 29-B/2022 art. 17 (decreto): 1 - Os profissionais da área da cultura que tenham registo válido no registo nacional de profissionais do setor das atividades artísticas, culturais e de espetáculo (RNPSAACE) são notificados pela IGAC para efeitos de co -/
theorem Spent_18364 : dateBefore 31 12 2022 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 35/2023 art. 2 (corpo): 1 - Para efeitos do disposto nos n.os 1 e 5 do artigo 10.º do Decreto-Lei n.º 97/2015, de 1 de junho, com as alterações introduzidas pelo Decreto-Lei n.º 115/2017, de 7 de setembro, os países de referência para 2023 são, -/
theorem Spent_18365 : dateBefore 31 12 2023 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 54-D/2023 art. 33 (decreto): Durante o ano de 2023 não é permitida a transferência dos direitos a pagamento obtidos da reserva nacional, para as candidaturas efetuadas no PU de 2022, ao abrigo do disposto nas alíneas a) e b) do n.º 1 e do n.º 12 do  -/
theorem Spent_18366 : dateBefore 31 12 2023 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 164/2023 art. 1 (corpo): A presente portaria procede, excecionalmente para o ano de 2023, à prorrogação dos prazos previstos no n.º 11 do artigo 10.º e na alínea b) do n.º 10 do artigo 11.º da Portaria n.º 79/2022, de 3 de fevereiro, até 31 de d -/
theorem Spent_18367 : dateBefore 31 12 2023 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 54-A/2023 art. 65 (decreto): 1 - Para efeitos dos anos de 2023 a 2025, o compromisso de partilha de dados previsto na alínea c) do n.º 3 do artigo 14.º, na alínea e) do n.º 3 do artigo 16.º, na alínea d) do n.º 1 do artigo 18.º, na alínea c) do n.º  -/
theorem Spent_18368 : dateBefore 31 12 2023 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings