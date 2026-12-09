import PtLaw.Basic
import Gen.Acts.S140
import Gen.Acts.S154
import Gen.Acts.S188
import Gen.Acts.S191
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 48249/1968 art. 1 (decreto): ireitos de importação sobre bens de equipamento, a que se refere a alínea a) do artigo 8.º da Lei n.º 2134, de 20 de Dezembro de 1967, deverão os industriais interessados -/
theorem DeadRef_4053 : citesRevoked a98104 "decreto" "1" a97656 { act := "Lei 2134/1967", art := "8", sub := "a", ctx := "" } := by decide +kernel

/-- DL 48255/1968 art. único (decreto): Não obstante o preceituado na alínea c) do artigo 12.º do Decreto-Lei n.º 46377, de 11 de Junho de 1965, o Decreto n.º 40122, de 8 de  -/
theorem DeadRef_4054 : citesRevoked a98111 "decreto" "único" a92132 { act := "DL 46377/1965", art := "12", sub := "c", ctx := "" } := by decide +kernel

/-- Decreto 48266/1968 art. 1 (decreto): os Correios, Telégrafos e Telefones autorizada, nos termos e para os efeitos do artigo 6.º do Decreto-Lei n.º 48234, de 31 de Janeiro de 1968, a celebrar com a Automática -/
theorem DeadRef_4055 : citesRevoked a98178 "decreto" "1" a97989 { act := "DL 48234/1968", art := "6", sub := "", ctx := "" } := by decide +kernel

/-- DL 48273/1968 art. 1 (decreto): 963, e que se tornem inábeis para o serviço por alguma das causas enumeradas no artigo 1.º do Decreto-Lei n.º 45684, de 27 de Abril de 1964. -/
theorem DeadRef_4057 : citesRevoked a98198 "decreto" "1" a89866 { act := "DL 45684/1964", art := "1", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings