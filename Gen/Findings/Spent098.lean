import PtLaw.Basic
import Gen.Acts.S098
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 43578/1961 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos às obras executadas, por virtude do contrato, mais de 2400000$00 no corrente -/
theorem Spent_18637 : dateBefore 31 12 1962 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 43579/1961 art. 2 (decreto): Seja qual for o valor dos trabalhos a realizar, não poderá a Junta Autónoma do Porto de Aveiro despender com pagamentos relativos às obras executadas, por virtude do contrato, mais de 1200000$00 no corrente ano e 300000$ -/
theorem Spent_18638 : dateBefore 31 12 1962 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 43588/1961 art. 6 (decreto): Até à reorganização dos quadros a que se referem os artigos 7.º dos Decretos-Leis n.os 36319 e 36619, respectivamente de 2 de Junho e 24 de Novembro de 1947, poderá o Ministro das Comunicações, por despacho a publicar no -/
theorem Spent_18639 : dateBefore 24 11 1947 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 43596/1961 art. 9 (decreto): O fundo de maneio será depositado em conta própria na Caixa Geral de Depósitos, Crédito e Previdência e os levantamentos fazem-se por meio de cheques assinados por um secretário adjunto da Defesa Nacional, pelo president -/
theorem Spent_18640 : dateBefore 31 12 1958 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 46001/1961 art. 5 (decreto): O resgate da concessão do caminho de ferro de Benguela abrangerá o do ramal de que trata este diploma, mediante as indemnizações referidas no artigo 56.º do contrato de 28 de Novembro de 1902 e no Decreto n.º 38661, de 2 -/
theorem Spent_18641 : dateBefore 28 2 1961 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 43601/1961 art. 5 (decreto): O resgate da concessão do caminho de ferro de Benguela abrangerá o do ramal de que trata este diploma, mediante as indemnizações referidas no artigo 56.º do contrato de 28 de Novembro de 1902 e no Decreto n.º 38661, de 2 -/
theorem Spent_18642 : dateBefore 28 2 1961 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 43620/1961 art. único (decreto): É prorrogado até 31 de Dezembro de 1961 o prazo a que se refere a parte final do n.º 9 do artigo 72.º do Código da Estrada, desde que os interessados façam prova de que já viviam no estrangeiro antes da entrada em vigor  -/
theorem Spent_18643 : dateBefore 31 12 1961 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings