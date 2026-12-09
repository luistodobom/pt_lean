import PtLaw.Basic
import Gen.Acts.S700
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 45/2003 art. 1 (decreto): 1 - Os contratos de trabalho a termo prorrogados até 31 de Dezembro de 2002 pelos Decretos-Leis n.os 68/2000, de 26 de Abril, 126/2001, de 17 de Abril, 118/2000, de 4 de Julho, e 130/2001, de 18 de Abril, mantêm-se em vi -/
theorem Spent_21636 : dateBefore 31 12 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 9/2003/M art. 11 (decreto): No ano de 2003, a aquisição, a permuta e a locação financeira, bem como o aluguer, de veículos com motor destinados ao transporte de pessoas e bens, incluindo ambulâncias, pelos serviços da administração pública regional -/
theorem Spent_21637 : dateBefore 31 12 2003 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 14/2003/A art. 9 (decreto): 1 - Em casos de reconhecida necessidade, sob proposta do secretário regional da tutela e mediante despacho do Secretário Regional da Presidência para as Finanças e Planeamento, poderão ser constituídos fundos de maneio,  -/
theorem Spent_21638 : dateBefore 31 1 2004 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 47/2003 art. 8 (decreto): A comercialização das moedas cunhadas ao abrigo do presente diploma legal é feita de acordo com as disposições aplicáveis do Decreto-Lei n.º 178/88, de 19 de Maio, até à publicação do novo regime legal das moedas de cole -/
theorem Spent_21639 : dateBefore 12 3 2003 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 50/2003 art. 2 (decreto): O artigo 3.º do Decreto-Lei n.º 183/2002, de 20 de Agosto, passa a ter a seguinte redacção: "Artigo 3.º Norma transitória 1 - É permitida até 30 de Junho de 2003 a comercialização de produtos que contenham 'carne(s)' com -/
theorem Spent_21640 : dateBefore 1 7 2003 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 54/2003 art. 26 (decreto): A assunção de encargos durante o ano de 2003, nos termos do artigo 69.º da Lei n.º 32-B/2002, de 30 de Dezembro, depende de autorização do Ministro da Defesa Nacional. -/
theorem Spent_21641 : dateBefore 31 12 2003 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 54/2003 art. 31 (decreto): 1 - As reposições efectuadas nos serviços e organismos integrados ou que venham a integrar-se no novo regime a que se refere o n.º 1 do artigo 2.º do presente diploma regem-se pelo disposto no artigo 6.º do Decreto-Lei n -/
theorem Spent_21642 : dateBefore 31 12 2003 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 14/2003 art. 20 (decreto): Esta Convenção estará aberta para a assinatura pelos Estados membros das Nações Unidas, ou por qualquer das suas agências especializadas ou pelos Estados Partes do Estatuto do Tribunal Internacional de Justiça e pelas or -/
theorem Spent_21643 : dateBefore 19 6 1993 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings