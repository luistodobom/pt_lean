import PtLaw.Basic
import Gen.Acts.S454
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 399-G/1984 art. 1 (decreto): 1 - As empresas são autorizadas a reavaliar, até 31 de Dezembro de 1984, os elementos do seu activo imobilizado corpóreo nos termos do presente diploma, independentemente de o terem ou não já reavaliado ao abrigo de outr -/
theorem Spent_20767 : dateBefore 31 12 1984 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 399-G/1984 art. 6 (decreto): 1 - Os movimentos contabilísticos inerentes à reavaliação são registados a débito e a crédito de uma subconta denominada «Reserva de reavaliação - Decreto-Lei n.º 399-6/84». 2 - Exceptuado o caso de dissolução da empresa -/
theorem Spent_20768 : dateBefore 31 12 1984 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 87/1984 art. 2 (anexo): Para os fins definidos no artigo 1.º e durante o período que se inicia em 1 de Janeiro de 1985 e termina na data da entrada em vigor do Tratado de Adesão de Portugal, pode ser afectado, a título de auxílio não reembolsáv -/
theorem Spent_20769 : dateBefore 1 1 1985 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings