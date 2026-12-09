import PtLaw.Basic
import Gen.Acts.S455
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto do Governo 87/1984 art. 2 (anexo): Para os fins definidos no artigo 1.º e durante o período que se inicia em 1 de Janeiro de 1985 e termina na data da entrada em vigor do Tratado de Adesão de Portugal, pode ser afectado, a título de auxílio não reembolsáv -/
theorem Spent_20770 : dateBefore 1 1 1985 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 2/1985/M art. 1 (decreto): Mediante declaração apresentada nos serviços da Direcção Regional da Segurança Social, passa a ser facultativa a inscrição na Segurança Social dos profissionais livres que à data da entrada em vigor do Decreto Legislativ -/
theorem Spent_20771 : dateBefore 31 1 1982 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings