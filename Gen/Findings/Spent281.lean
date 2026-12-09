import PtLaw.Basic
import Gen.Acts.S281
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 666/1974 art. 1 (decreto): É prorrogado até 31 de Dezembro de 1974 o regime previsto no Decreto-Lei n.º 309/74, de 8 de Julho, considerando-se igualmente prorrogados até 31 de Dezembro de 1974 e 15 de Janeiro de 1975, respectivamente, os prazos re -/
theorem Spent_20144 : dateBefore 15 1 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 673/1974 art. 2 (decreto): É autorizada a 11.ª Delegação da Direcção-Geral da Contabilidade Pública a mandar satisfazer, em conta da verba inscrita no capítulo 31.º, artigo 769.º, n.º 5, do actual orçamento do Ministério da Economia, a importância -/
theorem Spent_20145 : dateBefore 31 12 1973 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 687/1974 art. 31 (decreto): 1. O Conselho deverá iniciar, a curto prazo, um estudo das bases e do esquema para um novo acordo internacional do açúcar e apresentará um relatório aos Membros, o mais tardar até 31 de Dezembro de 1974. O relatório comp -/
theorem Spent_20146 : dateBefore 31 12 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 687/1974 art. 32 (decreto): O Acordo estará aberto, na sede da Organização das Nações Unidas até 24 de Dezembro de 1973 inclusive, à assinatura de todos os Governos convidados para a Conferência das Nações Unidas sobre o Açúcar, 1973. -/
theorem Spent_20147 : dateBefore 24 12 1973 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 687/1974 art. 33 (decreto): O Acordo ficará sujeito a ratificação, aceitação ou aprovação pelos Governos signatários, de acordo com os seus processos constitucionais. Salvo as disposições referidas no artigo 34.º, os instrumentos de ratificação, ac -/
theorem Spent_20148 : dateBefore 31 12 1973 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 710/1974 art. único (decreto): É concedido aos médicos que o não fizeram oportunamente o prazo de sessenta dias, a partir desta data, para apresentação na Direcção-Geral de Saúde do documento comprovativo de idoneidade técnica para o exercício das fun -/
theorem Spent_20149 : dateBefore 3 12 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings