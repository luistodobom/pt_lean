import PtLaw.Basic
import Gen.Acts.S251
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 452/1972 art. único (decreto): É mantido em vigor, no ano de 1973, o imposto extraordinário para a defesa do Estado de Angola, o qual se regerá pelas normas dos Decretos n.os 48272, 48444, 48922 e 57/70, respectivamente de 11 de Março e 21 da Junho de -/
theorem Spent_19962 : dateBefore 31 12 1973 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 457/1972 art. 7 (decreto): 1. As folhas, requisições de fundos e títulos necessários à liquidação do suplemento eventual deverão dar entrada nas respectivas repartições da Direcção-Geral da Contabilidade Pública até ao dia 7 de Dezembro de 1972. 2 -/
theorem Spent_19963 : dateBefore 7 12 1972 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 693/1972 art. 15 (decreto): 2. ... 3. ... 4 (transitório). Os antigos beneficiários ordinários ou extraordinários que não puderam ser reinscritos, por terem mais de 60 anos quando voltaram a exercer a profissão, poderão requerer a sua reinscrição n -/
theorem Spent_19965 : dateBefore 31 5 1973 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 490/1972 art. 2 (decreto): 1. Sem prejuízo de a administração vir a ser oportunamente confiada à Santa Casa da Misericórdia do Funchal, nos termos do n.º 2 do artigo 103.º do Decreto-Lei n.º 48358, de 27 de Abril de 1968, ao Hospital será aplicado -/
theorem Spent_19966 : dateBefore 27 4 1968 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 491/1972 art. 20 (decreto): A presente Convenção estará aberta em Oslo, até ao dia 15 de Agosto de 1972, à assinatura dos Estados convidados a participarem no Conferência sobre a Poluição dos Mares, que se reuniu nesta cidade de 19 a 22 de Outubro  -/
theorem Spent_19967 : dateBefore 15 8 1972 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings