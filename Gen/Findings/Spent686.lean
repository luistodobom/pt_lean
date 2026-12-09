import PtLaw.Basic
import Gen.Acts.S686
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 339-A/2001 art. 4 (decreto): No caso de o valor resultante da soma das participações sociais denominadas em euros nos termos do artigo 2.º não coincidir com o valor resultante da conversão do capital social constante do contrato de sociedade à taxa  -/
theorem Spent_21581 : dateBefore 30 6 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 339-A/2001 art. 5 (decreto): A entidade gestora de sistema centralizado, as entidades registadoras no sentido do artigo 61.º do Código dos Valores Mobiliários e os emitentes aplicam os princípios referidos nos artigos 2.º e 3.º aos valores em escudo -/
theorem Spent_21582 : dateBefore 31 1 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 339-A/2001 art. 6 (decreto): Os emitentes e as entidades depositárias no sentido do artigo 99.º do Código dos Valores Mobiliários procedem à actualização das menções nos títulos até 30 de Junho de 2002, através de carimbagem ou de substituição dos m -/
theorem Spent_21583 : dateBefore 30 6 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 4/2002/A art. 18 (decreto): 1 - As entidades que operam ATL devem solicitar a respectiva autorização de funcionamento até 180 dias após a entrada em vigor do presente diploma. 2 - As valências em funcionamento à data de entrada em vigor do presente -/
theorem Spent_21584 : dateBefore 31 8 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings