import PtLaw.Basic
import Gen.Acts.S218
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 133/1970 art. único (decreto): Fica autorizada a Comissão Administrativa de Obras da Santa Casa da Misericórdia de Lisboa a despender, durante o ano de 1970, em pagamentos relativos às obras de construção do prédio da Rua de S. Bento, 7, e Avenida de  -/
theorem Spent_19815 : dateBefore 31 12 1970 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 139/1970 art. 1 (decreto): 1. O mandato dos administradores por parte do Estado, nomeados nos termos do Decreto-Lei n.º 40833, de 29 de Outubro de 1956, terá sempre a duração de três anos, contados desde o dia imediato ao da primeira assembleia ge -/
theorem Spent_19816 : dateBefore 29 10 1956 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 139/1970 art. 3 (decreto): a) Se até àquela data ainda não se tiver efectuado a assembleia geral ordinária de 1970, no dia da realização dela; b) Em caso contrário, no dia 30 de Abril de 1970. 2. Os administradores nomeados há menos de três anos,  -/
theorem Spent_19817 : dateBefore 30 4 1970 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 172/1970 art. único (decreto): São autorizados os governos das províncias ultramarinas a elevar até 5 por cento ad valorem, quando as circunstâncias de cada província o justificarem, a taxa dos emolumentos gerais aduaneiros a que se refere o n.º 22.º  -/
theorem Spent_19818 : dateBefore 17 4 1970 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings