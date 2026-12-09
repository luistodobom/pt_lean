import PtLaw.Basic
import Gen.Acts.S715
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 119/2004 art. 3 (decreto): Os estágios ministrados pela Escola Prática da Guarda a primeiro-sargentos, nos anos de 2002 e 2003, consideram-se equivalentes ao curso de promoção a sargento-chefe, nos termos do presente diploma e para todos os efeito -/
theorem Spent_21682 : dateBefore 31 12 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 129/2004 art. 7 (decreto): 1 - Os titulares de certificados de exame CE de concepção ou de certificados de exame CE de tipo emitidos antes de 1 de Abril de 2004 relativamente aos dispositivos médicos referidos no artigo 1.º devem requerer, até 15  -/
theorem Spent_21683 : dateBefore 30 9 2004 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings