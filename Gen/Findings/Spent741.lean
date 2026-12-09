import PtLaw.Basic
import Gen.Acts.S741
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 1433-B/2006 art. 4 (decreto): Para efeitos da determinação dos montantes a liquidar em Janeiro de 2007, as taxas a aplicar são as fixadas na presente portaria, as quais incidem sobre as receitas e contribuições processadas durante o 2.º semestre do a -/
theorem Spent_21759 : dateBefore 31 12 2006 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 242-A/2006 art. 1 (decreto): O prazo a que se refere o n.º 2 do artigo 6.º do Decreto-Lei n.º 270/2002, de 2 de Dezembro, na redacção que lhe foi introduzida pelo Decreto-Lei n.º 127/2006, de 4 de Julho, é prorrogado até 31 de Dezembro de 2007. -/
theorem Spent_21760 : dateBefore 31 12 2007 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 3/2007 art. 1 (decreto): Dentro do volume de emissão de moeda metálica aprovado pelo Banco Central Europeu, a Imprensa Nacional-Casa da Moeda, S. A. (INCM), é autorizada a cunhar no ano de 2007 duas moedas correntes comemorativas, a moeda "Presi -/
theorem Spent_21761 : dateBefore 31 12 2007 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings