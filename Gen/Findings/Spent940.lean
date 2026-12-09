import PtLaw.Basic
import Gen.Acts.S940
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 56-A/2021 art. 2 (decreto): O artigo 37.º-A do Decreto-Lei n.º 10-A/2020, de 13 de março, na sua redação atual, passa a ter a seguinte redação: «Artigo 37.º-A [...] 1 - [...]. 2 - O artigo 20.º vigora até ao dia 30 de setembro de 2021. 3 - [...].» -/
theorem Spent_22599 : dateBefore 30 9 2021 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 144/2021 art. 1 (decreto): A presente portaria prorroga, até 31 de outubro de 2021, o prazo para apresentação das contas relativas ao ano de 2020 aos serviços do Instituto da Segurança Social, I. P., por parte das Instituições Particulares de Soli -/
theorem Spent_22600 : dateBefore 31 10 2021 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 22/2021/A art. 13 (decreto): O presente diploma vigora até 31 de dezembro de 2022, sem prejuízo da possibilidade de prorrogação no ano subsequente caso o beneficiário mantenha as condições previstas no artigo 6.º -/
theorem Spent_22602 : dateBefore 31 12 2022 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 156-C/2021 art. 10 (anexo): 1 - A Universidade da Maia tem selo, timbre, sinete, bandeira e hino, bem como outros símbolos próprios definidos e protegidos por lei. 2 - A divisa da Universidade da Maia é bonum studium, optimus labor (estudo sério, ó -/
theorem Spent_22603 : dateBefore 31 12 1991 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 64/2021 art. 2 (decreto): 1 - O montante de financiamento inicial da Linha de Apoio MPE é fixado por portaria dos membros do Governo responsáveis pelas áreas da economia e das finanças, não podendo, em qualquer caso, ser inferior a 100 milhões de -/
theorem Spent_22604 : dateBefore 31 12 2021 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings