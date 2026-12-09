import PtLaw.Basic
import Gen.Acts.S209
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 49192/1969 art. 10 (decreto): Para suportar, no ano de 1969, os encargos com a execução do presente diploma será aberto crédito especial com cobertura em anulação a efectuar em verbas de despesas ou em alterações representativas de aumentos de previs -/
theorem Spent_19769 : dateBefore 31 12 1969 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 49200/1969 art. 2 (decreto): Os alunos do ensino liceal poderão realizar na próxima época de Setembro até três exames de disciplinas do 7.º ano desde que utilizando esta concessão fiquem em condições de concluir uma das alíneas daquele ano. Marcello -/
theorem Spent_19770 : dateBefore 22 8 1969 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 49211/1969 art. 8 (decreto): O Estado manterá todos os seus direitos às instalações das empresas da rede eléctrica primária, constituídos até à data da fusão por força do regime jurídico aplicável às concessões outorgadas até à publicação do present -/
theorem Spent_19772 : dateBefore 26 12 1944 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 49225/1969 art. 51 (decreto): Se o adjudicatário completar os trabalhos de forma a ser possível iniciar a exploração comercial do 1.º escalão do empreendimento entre 1 de Janeiro de 1975 e a data fixada na alínea i) do n.º 1 do artigo 50.º, nos termo -/
theorem Spent_19773 : dateBefore 1 1 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 49227/1969 art. 12 (decreto): Os oficiais do Exército em comissão de serviço nas polícias das províncias ultramarinas que sejam promovidos à patente imediata e não tenham vaga na corporação em que servem poderão continuar no exercício das suas funçõe -/
theorem Spent_19774 : dateBefore 5 9 1969 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings