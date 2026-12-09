import PtLaw.Basic
import Gen.Acts.S620
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- RAR 28/1997 art. 12 (decreto): O disposto no n.º 1 do artigo 10.º e no n.º 2 do artigo 11.º não é aplicável, durante um período de transição que cessa em 31 de Dezembro de 1998 ou na data da adesão da Ucrânia ao GATT, consoante o que se verificar prim -/
theorem Spent_21361 : dateBefore 31 12 1998 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RAR 29/1997 art. 3 (decreto): Até 1 de Janeiro de 1996, a República da Áustria pode manter os direitos aduaneiros e o regime de licenças aplicáveis, à data da sua adesão, às bebidas espirituosas e ao álcool etílico não desnaturado, com um teor alcoól -/
theorem Spent_21362 : dateBefore 1 1 1996 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings