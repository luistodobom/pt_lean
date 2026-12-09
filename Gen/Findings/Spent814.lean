import PtLaw.Basic
import Gen.Acts.S814
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 1093/2010 art. 1 (decreto): Em derrogação do disposto na alínea c) do n.º 1 do artigo 16.º e nos n.os 1 dos artigos 17.º e 18.º da Portaria n.º 983/2008, de 2 de Setembro, para a campanha de 2009-2010 da ajuda aos destiladores que transformem subpr -/
theorem Spent_21989 : dateBefore 8 10 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 118-A/2010 art. 4 (decreto): Para efeitos do disposto no n.º 8 do artigo 11.º do Decreto-Lei n.º 363/2007, de 2 de Novembro, alterado pela Lei n.º 67-A/2007, de 31 de Dezembro, e pelo presente decreto-lei, é estabelecido que: a) A quota de potência  -/
theorem Spent_21990 : dateBefore 31 12 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings