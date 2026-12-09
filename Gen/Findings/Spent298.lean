import PtLaw.Basic
import Gen.Acts.S298
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 629/1975 art. 1 (decreto): É autorizada a Marinha, por intermédio do Conselho Administrativo da Administração Central da Marinha, a celebrar contrato para o fornecimento, em regime de aluguer, do equipamento mecanográfico necessário à execução das -/
theorem Spent_20230 : dateBefore 31 12 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 644/1975 art. 76 (decreto): 1. São incluídos no crédito ao Estado referido no artigo 25.º da presente Lei Orgânica os títulos de dívida pública que ao Banco foram entregues nos termos do n.º 1 da cláusula 8.ª do contrato de 29 de Junho de 1931. 2.  -/
theorem Spent_20231 : dateBefore 29 6 1931 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 645/1975 art. 8 (decreto): A Comissão de Coordenação Económica, criada pelo Decreto-Lei n.º 38008, de 23 de Outubro de 1950, será extinta até 31 de Dezembro de 1975, ficando, entretanto, a resolução dos assuntos que lhe respeitam na dependência do -/
theorem Spent_20232 : dateBefore 31 12 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings