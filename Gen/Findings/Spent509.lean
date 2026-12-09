import PtLaw.Basic
import Gen.Acts.S509
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 317/1988 art. único (decreto): 2 - Até à implementação do Instituto das Comunicações de Portugal, as suas funções no âmbito do Regulamento agora aprovado são transitoriamente asseguradas pela empresa pública Correios e Telecomunicações de Portugal. Vi -/
theorem Spent_20909 : dateBefore 26 8 1988 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 323/1988 art. 4 (decreto): 2 - É mantido em vigor o actual regime de classificação de serviço aplicável ao pessoal civil dos serviços departamentais das Forças Armadas até a sua ulterior revisão por decreto regulamentar. Visto e aprovado em Consel -/
theorem Spent_20910 : dateBefore 13 9 1988 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings