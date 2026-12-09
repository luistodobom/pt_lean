import PtLaw.Basic
import Gen.Acts.S409
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 32/1982 art. único (decreto): 2 - O presente diploma produz efeitos desde 1 de Julho de 1979 e até à entrada em vigor do Decreto-Lei n.º 534/79, de 31 de Dezembro. Francisco José Pereira Pinto Balsemão - João Maurício Fernandes Salgueiro - Vítor Pere -/
theorem Spent_20639 : dateBefore 24 2 1982 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 88/1982 art. 1 (decreto): À incorporação no capital das sociedades anónimas, em comandita por acções ou por quotas da reserva de reavaliação constituída nos termos do Decreto-Lei n.º 24/82, de 30 de Janeiro, é aplicável o disposto nos artigos 1.º -/
theorem Spent_20640 : dateBefore 31 10 1982 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings