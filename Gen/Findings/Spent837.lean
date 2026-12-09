import PtLaw.Basic
import Gen.Acts.S837
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 240/2012 art. 2 (decreto): 1 - Os sujeitos passivos que sejam proprietários, usufrutuários ou superficiários de prédios urbanos arrendados por contratos celebrados antes da entrada em vigor do Regime de Arrendamento Urbano, aprovado pelo Decreto-L -/
theorem Spent_22066 : dateBefore 31 10 2012 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 254/2012 art. 2 (decreto): 1 - No ano de 2013, as entidades que exploram as ZCA e ZCT com terrenos abrangidos pelo previsto no artigo anterior ficam isentas do pagamento da taxa anual a que se referem, respetivamente, as alíneas c) e d) do n.º 2 d -/
theorem Spent_22067 : dateBefore 31 12 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 44/2012 art. 2 (anexo): O disposto na alínea b) do n.º 1 do artigo 20.º é aplicável apenas às associações que tenham sido objeto de atribuição de licenças até à data de entrada em vigor da presente lei. Aprovada em 6 de julho de 2012. A Preside -/
theorem Spent_22068 : dateBefore 21 8 2012 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings