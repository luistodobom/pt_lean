import PtLaw.Basic
import Gen.Acts.S690
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 90/2002 art. 1 (decreto): O artigo 41.º do Decreto-Lei n.º 3/2001, de 10 de Janeiro, passa a ter a seguinte redacção: "Artigo 41.º [...] 1 - ... a) ... b) ... c) ... 2 - Até 31 de Dezembro de 2002 permanece em vigor o disposto na Portaria n.º 959 -/
theorem Spent_21598 : dateBefore 31 12 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 13/2002/A art. 23 (decreto): Os cursos do ensino recorrente e da educação extra-escolar em funcionamento à data de entrada em vigor do presente diploma regem-se, até ao seu termo, pelos regulamentos que presidiram à sua criação. Aprovado pela Assemb -/
theorem Spent_21599 : dateBefore 14 3 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DN 25/2002 art. 5 (anexo): Os projectos integrantes das candidaturas apresentadas no âmbito da presente medida deverão reunir as seguintes condições de elegibilidade: a) Enquadrarem-se no âmbito e objectivos da medida e nas linhas de estratégia se -/
theorem Spent_21600 : dateBefore 31 12 2004 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DN 25/2002 art. 6 (anexo2): Os projectos que integram as candidaturas apresentadas no âmbito da presente medida devem reunir as seguintes condições de elegibilidade: a) Enquadrarem-se no âmbito e objectivos da medida e nas linhas de estratégia sect -/
theorem Spent_21601 : dateBefore 31 12 2004 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DN 25/2002 art. 6 (anexo3): Os projectos integrantes das candidaturas apresentadas no âmbito da presente medida deverão reunir as seguintes condições de elegibilidade: a) Enquadrarem-se no âmbito e objectivos da medida e nas linhas de estratégia se -/
theorem Spent_21602 : dateBefore 31 12 2004 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 113/2002 art. único (decreto): "Artigo 209.º-A Dispensa de certificado médico de morte fetal É dispensado o certificado médico de morte fetal quando ocorra a interrupção voluntária da gravidez, prevista na alínea c) do n.º 1 do artigo 142.º do Código  -/
theorem Spent_21603 : dateBefore 4 4 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings