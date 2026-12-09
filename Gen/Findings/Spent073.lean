import PtLaw.Basic
import Gen.Acts.S073
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 325-A/2019 art. 2 (decreto): 1-A presente portaria aplica-se ao triénio 2020-2022, correspondente aos anos apícolas de 2020, 2021 e 2022, que decorrem de 1 de agosto do ano anterior a 31 de julho do ano em causa, sem prejuízo do disposto no artigo 7 -/
theorem Spent_18339 : dateBefore 31 12 2022 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 325-A/2019 art. 69 (decreto): 1-A execução material e financeira das candidaturas inicia-se a partir de 1 de agosto do ano civil anterior ano apícola em causa e deve estar concluída até 31 de julho desse mesmo ano, salvo o disposto no n.º 2 do artigo -/
theorem Spent_18340 : dateBefore 31 12 2022 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 232/2019 art. 21 (decreto): A operação, incluindo a candidatura e os pedidos de pagamento, está sujeita a ações de controlo administrativo e in loco a partir da data da submissão autenticada do termo de aceitação, nos termos previstos no Regulament -/
theorem Spent_18341 : dateBefore 17 7 2014 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 73-A/2020 art. 3 (corpo): A presente requisição civil produz efeitos até ao dia 30 de março de 2020 ou até fim da greve, se este ocorrer primeiro. -/
theorem Spent_18342 : dateBefore 30 3 2020 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 100/2020 art. 3 (corpo): É suspensa a produção de efeitos: a) Do artigo 3.º da Portaria n.º 341/2019, de 1 de outubro, na parte referente à apresentação de peças processuais com recurso aos formulários facultativos de articulados, incluindo nos  -/
theorem Spent_18343 : dateBefore 26 1 2021 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings