import PtLaw.Basic
import Gen.Acts.S926
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 87/2020 art. 2 (decreto): O prazo de apresentação de candidaturas à 5.ª edição do PEPAC-MNE previsto no artigo 2.º da Portaria n.º 70/2020, de 13 de março, é prorrogado até ao dia 30 de junho de 2020. -/
theorem Spent_22486 : dateBefore 30 6 2020 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 14-B/2020 art. 3 (decreto): É prorrogado até ao dia 30 de setembro de 2020 o prazo estabelecido no n.º 8 do artigo 4.º do Decreto-Lei n.º 5/2019, de 14 de janeiro, para a cessão de créditos titulados nos acordos de regularização de dívidas. -/
theorem Spent_22487 : dateBefore 30 9 2020 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 94-B/2020 art. 1 (decreto): 1 - A presente portaria suspende a verificação do requisito de não existência de dívidas de entidades candidatas ou promotoras ao IEFP, I. P., para a aprovação de candidaturas e realização de pagamentos de apoios finance -/
theorem Spent_22488 : dateBefore 30 6 2020 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 102-A/2020 art. 1 (decreto): 1 - A presente portaria estabelece um período excecional, entre 1 de maio e 30 de junho de 2020, durante o qual a comercialização de gasolina com especificações de inverno, ainda existente nas armazenagens em território  -/
theorem Spent_22489 : dateBefore 30 6 2020 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings