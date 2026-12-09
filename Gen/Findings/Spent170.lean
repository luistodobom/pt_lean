import PtLaw.Basic
import Gen.Acts.S170
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 47166/1966 art. 8 (decreto): O vencimento a considerar para efeito de contribuições e de benefícios aos inscritos ou aos titulares do direito às prestações regulamentares é a remuneração com carácter de regularidade ou de permanência, abrangendo o v -/
theorem Spent_19453 : dateBefore 31 12 1960 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 47195/1966 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos às obras executadas, por virtude do contrato, mais de 1200000$00 no corrente -/
theorem Spent_19454 : dateBefore 31 12 1967 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 47206/1966 art. 17 (decreto): 1. As funções de director dos Serviços Sociais podem ser desempenhadas pelo reitor ou pelo vice-reitor, e as de subdirector por este último quando director seja o primeiro, em qualquer dos casos mediante prévia autorizaç -/
theorem Spent_19455 : dateBefore 21 3 1952 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings