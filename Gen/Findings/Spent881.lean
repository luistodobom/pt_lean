import PtLaw.Basic
import Gen.Acts.S881
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DRR 2/2016/A art. 9 (decreto): 1 - Em casos de reconhecida necessidade, os serviços e organismos da administração pública regional, sob proposta do responsável máximo do serviço e mediante despacho do membro do Governo Regional da tutela, poderão cons -/
theorem Spent_22255 : dateBefore 30 12 2016 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 10/2016 art. 1 (decreto): O presente decreto-lei procede à alteração ao: a) Decreto-Lei n.º 187/2007, de 10 de maio, alterado pela Lei n.º 64-A/2008, de 31 de dezembro, e pelos Decretos-Leis n.os 167-E/2013, de 31 de dezembro, e 8/2015, de 14 de  -/
theorem Spent_22256 : dateBefore 31 12 2015 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings