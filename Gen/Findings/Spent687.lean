import PtLaw.Basic
import Gen.Acts.S687
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 23/2002 art. 22 (decreto): A assunção de encargos durante o ano de 2002, nos termos do artigo 76.º da Lei n.º 109-B/2001, de 27 de Dezembro, depende de autorização do Ministro da Defesa Nacional. -/
theorem Spent_21585 : dateBefore 31 12 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 23/2002 art. 25 (decreto): 1 - As reposições efectuadas nos serviços e organismos integrados ou que venham a integrar-se no novo regime a que se refere o n.º 1 do artigo 3.º do presente diploma regem-se pelo disposto no artigo 6.º do Decreto-Lei n -/
theorem Spent_21586 : dateBefore 31 12 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 23/2002 art. 40 (decreto): É prorrogado, a título excepcional, até 31 de Dezembro de 2002 o prazo previsto nos artigos l.º e 5.º do Decreto-Lei n.º 297/87, de 31 de Julho, sendo aplicável a este último o preceituado no n.º 1 do artigo 21.º do Decr -/
theorem Spent_21587 : dateBefore 31 12 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DR 5-A/2002 art. 2 (decreto): Os quantitativos das taxas actualmente praticadas mantêm-se em vigor até à sua substituição, até à publicação da portaria prevista na alínea a) do n.º 1 do artigo 18.º do Decreto-Lei n.º 102/90, de 21 de Março, na redacç -/
theorem Spent_21588 : dateBefore 7 2 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 9/2002/A art. 9 (decreto): 1 - Em casos de reconhecida necessidade, sob proposta do secretário regional da tutela e mediante despacho do Secretário Regional da Presidência para as Finanças e Planeamento, poderão ser constituídos fundos de maneio p -/
theorem Spent_21589 : dateBefore 31 1 2003 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RAR 8/2002 art. 63 (decreto): 1 - O original do presente Acordo, feito num único exemplar, em língua inglesa, ficará disponível junto da Comissão Económica das Nações Unidas para a Ásia e Extremo Oriente, em Banguecoque, até 31 de Janeiro de 1966, po -/
theorem Spent_21590 : dateBefore 31 1 1966 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RAR 8/2002 art. 64 (decreto): 1 - O presente Acordo será sujeito a ratificação ou aceitação pelos signatários. Os instrumentos de ratificação ou aceitação serão depositados junto do Depositário até 30 de Setembro de 1966. O Depositário notificará dev -/
theorem Spent_21591 : dateBefore 30 9 1966 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings