import PtLaw.Basic
import Gen.Acts.S177
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 47521/1967 art. 2 (decreto): A licença de ampliação será concedida com o exclusivo fabrico na metrópole, pelo período de quinze anos, a contar da data da licença, considerando-se prorrogado até final deste período o exclusivo concedido, nos termos d -/
theorem Spent_19526 : dateBefore 18 2 1955 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 47535/1967 art. único (decreto): É a Direcção-Geral dos Serviços Hidráulicos autorizada a despender no ano de 1967 a importância de 1800000$00, ou o que se apurar como saldo do contrato, para a execução da empreitada de construção de um troço do cais co -/
theorem Spent_19527 : dateBefore 31 12 1967 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 47539/1967 art. 1 (decreto): Fica a Administração-Geral dos Correios, Telégrafos e Telefones, observadas que sejam as disposições do Decreto-Lei n.º 41375, de 19 de Novembro de 1957, autorizada a celebrar contratos escritos para o fornecimento das s -/
theorem Spent_19528 : dateBefore 31 12 1967 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings