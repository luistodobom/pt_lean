import PtLaw.Basic
import Gen.Acts.S286
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 97/1975 art. 5 (decreto): Até à realização das necessárias alterações orçamentais, os encargos com a execução do disposto neste decreto-lei serão satisfeitos da conta das disponibilidades das correspondentes dotações inscritas no orçamento do Min -/
theorem Spent_20179 : dateBefore 21 2 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 164/1975 art. 3 (decreto): As novas remunerações das categorias não incluídas nas tabelas anexas a esta portaria serão fixadas em importâncias iguais às das categorias que tiverem correspondência exacta nas tabelas em vigor até 31 de Dezembro de 1 -/
theorem Spent_20180 : dateBefore 31 12 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 164/1975 art. 4 (decreto): Quando se não verificar o condicionalismo previsto no artigo anterior, deverá calcular-se a nova remuneração, arredondada para a centena de escudos superior, a confirmar pelos Serviços Actuariais da Direcção-Geral da Pre -/
theorem Spent_20181 : dateBefore 31 12 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 114-A/1975 art. 3 (decreto): 1. A apresentação de candidaturas compete aos partidos políticos e far-se-á, perante o corregedor-presidente da 1.ª Vara Cível do Círculo Judicial de Lisboa, até 10 de Março de 1975. 2. Terminado o prazo para apresentaçã -/
theorem Spent_20182 : dateBefore 10 3 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 125/1975 art. 18 (decreto): 1. Os móveis, utensílios e demais equipamento de secretaria, bem como a documentação da Direcção-Geral de Justiça e do Conselho Superior Judiciário do Ultramar, transitam para o Gabinete dos Assuntos Jurídicos. 2. A liqu -/
theorem Spent_20183 : dateBefore 31 12 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings