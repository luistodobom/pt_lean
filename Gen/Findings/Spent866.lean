import PtLaw.Basic
import Gen.Acts.S866
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 22/2015 art. 4 (decreto): 1 - Mantêm-se no Portal da Imprensa Regional as publicações periódicas que, à data da entrada em vigor do presente decreto-lei, se encontrem já alojadas ou com pedidos pendentes para o efeito. 2 - A infraestrutura que su -/
theorem Spent_22195 : dateBefore 31 12 2015 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 3/2015/A art. 9 (decreto): 1 - Em casos de reconhecida necessidade, os serviços e organismos da administração pública regional, sob proposta do responsável máximo do serviço e mediante despacho do secretário regional da tutela, poderão constituir  -/
theorem Spent_22196 : dateBefore 15 12 2015 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings