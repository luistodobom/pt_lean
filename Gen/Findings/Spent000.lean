import PtLaw.Basic
import Gen.Acts.S000
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 39987/1954 art. 49 (decreto): 1. Os reflectores dos reboques e semi-reboques só a partir de 1 de Abril de 1955 deverão obedecer aos modelos constantes do quadro n.º 8. Nos reboques ou semi-reboques matriculados ou em utilização antes daquela data pod -/
theorem Spent_17431 : dateBefore 1 7 1955 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 50/1980 art. XIX (decreto): A presente Convenção estará aberta à assinatura em Washington até 30 de Abril de 1973 e, depois desta data, em Berna até 31 de Dezembro de 1974. -/
theorem Spent_17432 : dateBefore 31 12 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 21/2006 art. 3 (decreto): 1 - É submetida a regime florestal parcial e integrada no núcleo da Guarda do perímetro florestal da serra da Estrela uma parcela de terreno com a área de 186700 m2, situada na freguesia de Vale de Estrela, concelho da G -/
theorem Spent_17433 : dateBefore 31 12 1998 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto do Governo 51/1984 art. 10 (decreto): O presente Acordo será aplicado, após o termo do seu período de vigência, às medidas de cooperação iniciadas antes do referido termo e ainda em curso até à sua conclusão. Feito em Lisboa aos 14 de Maio de 1983, em 2 exem -/
theorem Spent_17434 : dateBefore 14 5 1983 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings