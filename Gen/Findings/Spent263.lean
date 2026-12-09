import PtLaw.Basic
import Gen.Acts.S263
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 469/1973 art. 3 (decreto): 1. À região vinícola da Madeira é aplicável o disposto nos Decretos-Leis n.os 26317, 40037, 43550 e 47966, respectivamente de 30 de Janeiro de 1936, 18 de Janeiro de 1955, 21 de Março de 1961 e 27 de Setembro de 1967, be -/
theorem Spent_20040 : dateBefore 27 9 1967 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 480/1973 art. 4 (decreto): 1. As Corporações promoverão, até 31 de Dezembro, a alteração dos seus regimentos por forma a adaptá-los ao disposto no presente diploma. 2. As dúvidas emergentes da aplicação deste decreto são resolvidas por despacho do -/
theorem Spent_20041 : dateBefore 20 9 1973 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 485/1973 art. 1 (decreto): O titular do abono de família concedido sem sujeição a limite de idade, nos termos da última parte do artigo 60.º do Decreto n.º 45266, de 23 de Setembro de 1963, tem direito a um subsídio mensal vitalício, cumulável com -/
theorem Spent_20042 : dateBefore 23 9 1963 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 499/1973 art. 2 (decreto): 2. Os investigadores que à face da lei anterior tinham direito à concessão de uma diuturnidade e a requereram, sem que até agora lhes tenha sido atribuída, serão abonados dos vencimentos correspondentes ao grupo da categ -/
theorem Spent_20043 : dateBefore 20 11 1969 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings