import PtLaw.Basic
import Gen.Acts.S271
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 127/1974 art. 63 (decreto): O presente Acordo estará aberto, na sede da Organização das Nações Unidas, a partir de 15 de Novembro de 1972 até 15 de Janeiro de 1973, inclusive, à assinatura de todos os Governos convidados para a Conferência das Naçõ -/
theorem Spent_20083 : dateBefore 15 1 1973 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 131/1974 art. único (decreto): 2. Pode também autorizar a dispensa da realização de concurso e da celebração de contrato escrito nas mesmas despesas até 200000$00. Visto e aprovado em Conselho de Ministros. - Marcello Caetano - Manuel Artur Cotta Agos -/
theorem Spent_20084 : dateBefore 27 3 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 144/1974 art. 1 (decreto): É aprovado o Regulamento do Fundo de Reconstituição do Capital Investido e não Recuperado pelos Accionistas da Companhia do Caminho de Ferro de Benguela, destinado a reconstituir o capital investido e não recuperado pelo -/
theorem Spent_20085 : dateBefore 31 12 1971 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 153/1974 art. 4 (decreto): 1. Ao chefe de secção do Plano de Fomento da Direcção dos Serviços de Finanças é mantida, durante a execução do IV Plano de Fomento, a gratificação mensal de 1500$00, estabelecida pelo artigo 72.º do Decreto n.º 42672, d -/
theorem Spent_20086 : dateBefore 23 11 1959 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings