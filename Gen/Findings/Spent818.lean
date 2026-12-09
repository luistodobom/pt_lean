import PtLaw.Basic
import Gen.Acts.S818
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 1313/2010 art. 1 (decreto): Até 31 de Dezembro de 2011 é proibida a captura, manutenção a bordo, desembarque, venda e transporte de pé-de-burrinho (Chamelea gallina) capturado na Zona Ocidental Sul definida no artigo 11.º do Regulamento da Pesca po -/
theorem Spent_21995 : dateBefore 31 12 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 1315/2010 art. 2 (decreto): As sociedades financeiras de microcrédito podem conceder microcréditos até ao valor máximo de (euro) 25 000 por mutuário, sem prejuízo das normas prudenciais aplicáveis. O Ministro de Estado e das Finanças, Fernando Teix -/
theorem Spent_21996 : dateBefore 16 12 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RAR 141/2010 art. 15 (decreto): A presente Convenção, feita em Dublin em 30 de Maio de 2008, será aberta à assinatura de todos os Estados em 3 de Dezembro de 2008, em Oslo, e, depois dessa data, estará aberta à assinatura na sede da Organização das Naç -/
theorem Spent_21997 : dateBefore 3 12 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 34/2010/A art. 27 (decreto): Fica suspensa durante o ano de 2011 a aplicação da Portaria n.º 87/2010, de 8 de Setembro, relativamente à comparticipação das famílias pela utilização dos serviços de ama, creches, jardins-de-infância, nas vertentes de  -/
theorem Spent_21998 : dateBefore 31 12 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 1330/2010 art. 1 (decreto): É fixado em (euro) 482,40 o valor médio de construção, por metro quadrado, para efeitos do artigo 39.º do Código do IMI, a vigorar no ano de 2011. -/
theorem Spent_21999 : dateBefore 31 12 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings