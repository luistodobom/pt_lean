import PtLaw.Basic
import Gen.Acts.S220
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 236/1970 art. 1 (decreto): 1. Enquanto não se proceder à reforma do regime fiscal dos corpos administrativos, será o orçamento do Ministério do Interior dotado com a importância correspondente à média anual do imposto a que se refere o artigo 720. -/
theorem Spent_19823 : dateBefore 31 12 1967 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 242/1970 art. único (decreto): Nos termos do n.º 2 do artigo 1.º do Decreto-Lei n.º 49414, de 24 de Novembro de 1969, é fixada em 300000 contos a importância das obrigações a emitir, no ano de 1970, pelo governador-geral de Angola ao abrigo do n.º 1 d -/
theorem Spent_19824 : dateBefore 31 12 1970 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 254/1970 art. 1 (decreto): 1. É autorizado o Governo da província de Macau a prestar aval ao Banco de Fomento Nacional para garantia de um empréstimo a contrair pelo Leal Senado da Câmara de Macau, até ao montante de 25000 contos e respectivos enc -/
theorem Spent_19825 : dateBefore 31 12 1969 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 283/1970 art. 13 (decreto): § 1.º ... § 2.º ... § 3.º O director dos Serviços Sociais pode facultar casa diversa do tipo que lhe competir ao beneficiário que careça de habitação condigna até que vague a casa do tipo que lhe corresponda. 2.º A prese -/
theorem Spent_19826 : dateBefore 15 6 1970 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings