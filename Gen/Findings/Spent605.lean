import PtLaw.Basic
import Gen.Acts.S605
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DLR 17-A/1995/A art. 2 (decreto): A alteração ao limite do endividamento a que se procede no presente diploma visa exclusivamente permitir ao Governo Regional emitir, até 31 de Dezembro de 1995, um empréstimo obrigacionista, a subscrever integralmente pe -/
theorem Spent_21290 : dateBefore 31 12 1995 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RCM 153/1995 art. 66 (decreto): 1 - A rede ferroviária é constituída pela linha de Évora, que se desenvolve no concelho desde Vila Viçosa até ao limite do concelho de Borba. 2 - Observar-se-á em toda a sua extensão o regime previsto no Regulamento para -/
theorem Spent_21291 : dateBefore 21 8 1954 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 318/1995 art. 2 (decreto): Relativamente aos cursos de ensino secundário aprovados anteriormente ao Decreto-Lei n.º 286/89, de 29 de Agosto, o Ministro da Educação fixa, por portaria, até 30 de Setembro do ano anterior ao da candidatura ao ensino  -/
theorem Spent_21292 : dateBefore 10 10 1995 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 41/1995 art. 33 (decreto): A presente Convenção está aberta à assinatura dos Estados membros das Nações Unidas ou de qualquer das suas organizações especializadas, dos Estados que aderiram ao Estatuto do Tribunal Internacional de Justiça, bem como -/
theorem Spent_21294 : dateBefore 13 10 1995 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 41/1995 art. 35 (decreto): As funções de secretariado referidas no artigo 23.º serão exercidas, a título provisório e até ao fim da 1.ª sessão da Conferência das Partes, pelo Secretariado criado pela Assembleia Geral das Nações Unidas, na sua Reso -/
theorem Spent_21295 : dateBefore 22 12 1992 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings