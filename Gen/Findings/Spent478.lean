import PtLaw.Basic
import Gen.Acts.S478
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 194/1986 art. 9 (decreto): Durante o período de instalação do Centro será inscrita no orçamento da Universidade de Évora, sob proposta desta, uma verba global destinada ao desenvolvimento daquele, a qual será gerida, nos termos da lei, pelos órgão -/
theorem Spent_20841 : dateBefore 30 6 1986 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 202/1986 art. 6 (decreto): É mantido pela EDP - Electricidade de Portugal, E. P., o adicional de 8% da factura de electricidade fornecida em alta, média e baixa tensão até 31 de Dezembro de 1990, nos termos da Portaria n.º 31-M/85, de 12 de Janeir -/
theorem Spent_20842 : dateBefore 31 12 1990 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 213/1986 art. 8 (decreto): O regime de precedências e as respectivas tabelas e o regime de transição de ano que, ao abrigo de disposições genéricas ou específicas, vigorassem no ano lectivo de 1985-1986 em cada estabelecimento de ensino superior m -/
theorem Spent_20843 : dateBefore 18 7 1986 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 13/1986/M art. 1 (decreto): O n.º 3 do artigo 1.º, a alínea a) do n.º 1 do artigo 2.º, o n.º 1 do artigo 7.º, o n.º 2 do artigo 8.º, os n.os 1 e 2 do artigo 9.º, os n.os 2, 3, 4 e 5 do artigo 10.º e o artigo 13.º do Decreto Regulamentar Regional n. -/
theorem Spent_20844 : dateBefore 1 9 1985 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 13/1986/M art. 13 (decreto): Art. 2.º É aditado ao Decreto Regulamentar Regional n.º 18/85/M, de 26 de Agosto, um n.º 3 do artigo 17.º, com a seguinte redacção: Art. 17.º - 1 - ... 2 - ... 3 - As disposições dos diplomas a que se refere o número ant -/
theorem Spent_20845 : dateBefore 11 7 1986 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings