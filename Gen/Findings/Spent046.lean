import PtLaw.Basic
import Gen.Acts.S046
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DRR 23/2022/A art. 19 (decreto): 1 - A execução das operações deve iniciar-se no prazo máximo de seis meses após a submissão do termo de aceitação, sem prejuízo de situações não imputáveis ao beneficiário e aceites pelo IAMA, IPRA. 2 - Todas as operaçõe -/
theorem Spent_17840 : dateBefore 31 10 2026 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 3/2023/A art. 19 (corpo): 1 - A execução das operações deve iniciar-se no prazo máximo de 6 meses após a submissão do termo de aceitação e estar concluída no prazo máximo de 24 meses, salvo motivos não imputáveis ao beneficiário e aceites pela DR -/
theorem Spent_17841 : dateBefore 30 6 2026 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 22/2024/A art. 4 (corpo): Podem beneficiar dos apoios objeto do presente diploma os agricultores que tenham procedido à compra de sementes de milho e, ou, de sorgo, para o cultivo no ano de 2024. -/
theorem Spent_17842 : dateBefore 31 12 2024 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 9/2025/M art. 23 (decreto): Até à entrada em vigor dos diplomas que aprovam a organização interna dos serviços do GSRTAC, mantêm-se em vigor a Portaria n.º 73/2020, de 10 de março, da então Vice-Presidência do Governo Regional e da Secretaria Regio -/
theorem Spent_17843 : dateBefore 22 12 2021 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 9/2025/M art. 25 (decreto): 1 - Mantém-se em vigor até que seja revogada, a lista nominativa do pessoal abrangido pelo sistema centralizado de gestão da SRTAC, aprovada pelo despacho do Secretário Regional de Turismo e Cultura datado de 14 de outub -/
theorem Spent_17844 : dateBefore 28 10 2020 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DN 61-A/1995 art. 10 (decreto): 1 - Só deverão ser apoiados os projectos cuja concretização se verifique até 30 de Junho de 2001, sem prejuízo do que vier a ser estabelecido em regulamentação específica. 2 - Quando a data prevista para a concretização  -/
theorem Spent_17845 : dateBefore 30 6 2001 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DN 56/1998 art. 5 (decreto): O presente despacho vigorará desde o dia imediato ao da sua publicação até 31 de Dezembro de 1999. -/
theorem Spent_17846 : dateBefore 31 12 1999 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings