import PtLaw.Basic
import Gen.Acts.S752
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 638/2007 art. 32 (anexo): 1 - A organização interna dos serviços será implementada de forma gradual pelo CD, até 30 de Abril de 2008, não podendo ser ultrapassado, até àquela data, o número de unidades da estrutura orgânica anterior. 2 - Findo o  -/
theorem Spent_21796 : dateBefore 30 4 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 709/2007 art. 2 (decreto): É aditado a subalínea v) à alínea c) do n.º 27.º da Portaria n.º 471/2007, de 18 de Abril, com a seguinte redacção: "c) ... i) ... ii) ... iii) ... iv) ... v) Enviar, impreterivelmente, até ao dia 6 de Julho de 2007, os  -/
theorem Spent_21797 : dateBefore 6 7 2007 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings