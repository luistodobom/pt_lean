import PtLaw.Basic
import Gen.Acts.S871
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 180/2015 art. 1 (decreto): No ano de 2015, o período crítico no âmbito do Sistema de Defesa da Floresta Contra Incêndios, vigora de 1 de julho a 30 de setembro, e nele devem ser asseguradas medidas especiais de prevenção contra incêndios florestai -/
theorem Spent_22209 : dateBefore 31 12 2015 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RAR 66/2015 art. 43 (decreto): O Protocolo está aberto à assinatura de todas as Partes na Convenção Quadro da Organização Mundial de Saúde para o Controlo do Tabaco na sede da Organização Mundial de Saúde, em Genebra, de 10 a 11 de janeiro de 2013, e, -/
theorem Spent_22210 : dateBefore 9 1 2014 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 192/2015 art. 2 (decreto): Os possuidores de armas classificadas e registadas ao abrigo do regime anterior como armas de caça grossa que tenham procedido à renovação dos alvarás, licenças ou outras autorizações em data anterior à entrada em vigor  -/
theorem Spent_22211 : dateBefore 31 12 2016 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings