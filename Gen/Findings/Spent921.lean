import PtLaw.Basic
import Gen.Acts.S921
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 299/2019 art. 3 (decreto): Até 31 de dezembro de 2020, o número máximo de consultores seniores e coordenadores a exercer funções no JurisAPP é fixado, em ambos os casos, em quatro. -/
theorem Spent_22468 : dateBefore 31 12 2020 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 304/2019 art. 1 (decreto): 1 - A presente portaria procede à definição dos requisitos funcionais da habitação e da edificação em conjunto, aplicáveis às operações de reabilitação em edifícios ou frações com licença de construção emitida até 1 de j -/
theorem Spent_22469 : dateBefore 1 1 1977 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 327/2019 art. 2 (decreto): O anexo i da Portaria n.º 38/2019, de 11 de janeiro, passa a ter a seguinte redação: «ANEXO I [...] Despesas elegíveis 1.1 - Elaboração ou revisão de estudos e projetos e de ações de consultoria, designadamente jurídica, -/
theorem Spent_22470 : dateBefore 1 1 2014 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 334/2019 art. 1 (decreto): Fica a Secretaria-Geral da Administração Interna autorizada a assumir os encargos orçamentais relativos à Adenda ao Protocolo com a APAV, para os anos de 2019 e 2020, até ao montante máximo de (euro) 390.000 (trezentos e -/
theorem Spent_22471 : dateBefore 31 12 2019 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings