import PtLaw.Basic
import Gen.Acts.S820
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 45/2011 art. 1 (decreto): Em derrogação do disposto no n.º 1 do artigo 19.º-B do Regulamento da Pesca nas Águas Interiores não Oceânicas do Rio Tejo, aprovado pela Portaria n.º 569/90, de 19 de Julho, na redacção dada pela Portaria n.º 618/2006,  -/
theorem Spent_22005 : dateBefore 31 12 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 1/2011/A art. 9 (decreto): 1 - Em casos de reconhecida necessidade, sob proposta do secretário regional da tutela e mediante despacho do Vice-Presidente do Governo Regional, poderão ser constituídos fundos de maneio, por conta das dotações inscrit -/
theorem Spent_22006 : dateBefore 31 3 2012 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 70/2011 art. 5 (decreto): Sem prejuízo do disposto no n.º 1 do artigo 1.º, o presente regime aplica-se a partir de 1 de Janeiro de 2011 até 31 de Dezembro de 2013. O Secretário de Estado Adjunto, da Indústria e do Desenvolvimento, Fernando Medina -/
theorem Spent_22007 : dateBefore 31 12 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 71/2011 art. 1 (decreto): Excepcionalmente, para os consumidores de energia eléctrica que desejem prestar o serviço de interruptibilidade durante o ano interruptível compreendido entre 1 de Novembro de 2010 e 31 de Outubro de 2011, não é aplicáve -/
theorem Spent_22008 : dateBefore 31 10 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings