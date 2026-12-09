import PtLaw.Basic
import Gen.Acts.S364
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 74/1979 art. 4 (decreto): O presente Protocolo fica aberto a assinatura, em Madrid, junto do Governo de Espanha, que passará a ser designado por «o Depositário», até 31 de Outubro de 1978, inclusive. -/
theorem Spent_20488 : dateBefore 31 10 1978 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 74/1979 art. 10 (decreto): Se em 31 de Dezembro de 1979 tiver sido negociado um novo Acordo e tiver recebido o número de assinaturas requerido para poder entrar em vigor após ratificação, aceitação ou aprovação, mas que esse novo Acordo não tenha  -/
theorem Spent_20489 : dateBefore 31 12 1979 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 262/1979 art. único (decreto): É prorrogado até ao momento da entrega das cautelas representativas dos títulos de dívida pública emitidos nos termos dos artigos 18.º e seguintes da Lei n.º 80/77, de 26 de Outubro, o prazo prescrito no artigo 1.º do De -/
theorem Spent_20490 : dateBefore 18 7 1979 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 272/1979 art. 72-O (decreto): s médicos veterinários inspectores ou os médicos veterinários ajuramentados poderão propor à administração dos estabelecimentos de abate onde exercem as suas funções que um ou mais empregados os coadjuvem durante os serv -/
theorem Spent_20491 : dateBefore 8 7 1979 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings