import PtLaw.Basic
import Gen.Acts.S151
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 46217/1965 art. 2 (decreto): Seja qual for o valor dos trabalhos a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos aos mesmos, por virtude do contrato, mais de 30379$10 no corrente ano e  -/
theorem Spent_19211 : dateBefore 31 12 1966 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 46218/1965 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos às obras executadas, por virtude do contrato, mais de 347000$00 no corrente  -/
theorem Spent_19212 : dateBefore 31 12 1966 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 46223/1965 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos às obras executadas por virtude do contrato mais de 600000$00 no corrente an -/
theorem Spent_19213 : dateBefore 31 12 1966 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 46224/1965 art. único (decreto): Poderá o Ministro da Educação Nacional prorrogar, por despacho, até dois anos, o prazo fixado no § 1.º do artigo 26.º do Decreto n.º 39001, de 20 de Novembro de 1952, quando isso se mostrar conveniente em face de condiçõ -/
theorem Spent_19214 : dateBefore 13 3 1965 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 46225/1965 art. 2 (decreto): Seja qual for o valor dos trabalhos a efectuar, não poderá a Direcção-Geral da Aeronáutica Civil despender com pagamentos relativos a trabalhos executados por virtude do contrato mais de 8000000$00 no corrente ano, 16000 -/
theorem Spent_19215 : dateBefore 31 12 1967 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 46230/1965 art. único (decreto): Na província de Angola são extensivas à Polícia de Segurança Pública, em que se integrou a Guarda Fiscal, e prorrogadas até 30 de Junho de 1965 as disposições do Decreto n.º 44984, de 18 de Abril de 1963. Paços do Govern -/
theorem Spent_19216 : dateBefore 30 6 1965 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 46256/1965 art. 1 (decreto): Até à publicação do novo regime sobre o condicionamento do plantio da vinha fica suspensa a concessão de autorizações ao abrigo das alíneas a), b), c), d) e e) do artigo 4.º do Decreto-Lei n.º 38525, de 23 de Novembro de -/
theorem Spent_19218 : dateBefore 23 11 1951 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings