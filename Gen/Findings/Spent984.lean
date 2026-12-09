import PtLaw.Basic
import Gen.Acts.S984
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DRR 8/2026/M art. 8 (decreto): Até à entrada em vigor dos diplomas que aprovam a organização interna referida no artigo 5.º, mantém-se em vigor a Portaria n.º 717/2024, de 2 de dezembro, publicada no Jornal Oficial da Região Autónoma da Madeira (JORAM -/
theorem Spent_22870 : dateBefore 2 12 2024 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 6/2026/A art. 2 (decreto): O artigo 19.º do Decreto Regulamentar Regional n.º 23/2022/A, de 15 de novembro, alterado pelo Decreto Regulamentar Regional n.º 5/2023/A, de 21 de fevereiro, e pelo Decreto Regulamentar Regional n.º 5/2025/A, de 22 de j -/
theorem Spent_22871 : dateBefore 31 8 2026 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 84/2026 art. 64 (decreto): 1 - Todas as remissões efetuadas para a legislação mencionada no artigo seguinte devem considerar-se efetuadas para o presente decreto-lei. 2 - A forma de registo prevista no n.º 2 do artigo 19.º, até entrada em vigor de -/
theorem Spent_22872 : dateBefore 15 3 2006 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 87/2026 art. 12 (decreto): A gratuitidade prevista no artigo 14.º da Lei n.º 65/2019, de 23 de agosto, mantém-se durante o período compreendido entre 1 de janeiro de 2026 e a data de entrada em vigor do presente decreto-lei. -/
theorem Spent_22873 : dateBefore 1 1 2026 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 87/2026 art. 13 (decreto): O procedimento de conciliação administrativa realizado por técnico habilitado previsto na alínea a) do n.º 3 do artigo 7.º-A da Lei n.º 65/2019, de 23 de agosto, é gratuito até 30 de setembro de 2026. -/
theorem Spent_22874 : dateBefore 30 9 2026 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings