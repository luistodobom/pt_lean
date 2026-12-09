import PtLaw.Basic
import Gen.Acts.S032
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 113/2013 art. 64 (decreto): 1 - O disposto nos artigos 42.º a 51.º não é aplicável aos projetos aprovados antes de 1 de janeiro de 2013 e cuja duração não ultrapasse 1 de janeiro de 2018. 2 - Os projetos aprovados antes de 1 de janeiro de 2013, cu -/
theorem Spent_17702 : dateBefore 1 1 2018 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 61/2013 art. 7 (anexo2): A análise das contas preexistentes de menor valor de pessoas singulares deve estar concluída até 31 de dezembro de 2017. -/
theorem Spent_17703 : dateBefore 31 12 2017 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 61/2013 art. 9 (anexo2): A análise das contas preexistentes de elevado valor de pessoas singulares deve estar concluída até 31 de dezembro de 2016. -/
theorem Spent_17704 : dateBefore 31 12 2016 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 61/2013 art. 14 (anexo2): Sem prejuízo de decisão em contrário da instituição financeira reportante, quer no que diz respeito a todas as contas preexistentes de entidades quer, separadamente, no que diz respeito a qualquer grupo claramente identi -/
theorem Spent_17705 : dateBefore 31 12 2015 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 61/2013 art. 18 (anexo2): 1 - A análise das contas preexistentes de entidades cujo saldo ou valor agregado exceda USD 250 000, em 31 de dezembro de 2015, deve estar concluída até 31 de dezembro de 2017. 2 - A análise das contas preexistentes de e -/
theorem Spent_17706 : dateBefore 31 12 2017 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 140/2013 art. 23 (corpo): 1 - (Revogado); 2 -  (Revogado); 3 - A aquisição de bens e serviços nos domínios dos sistemas de informação destinados à Agência pode realizar-se, durante o período de um ano a contar da data da entrada em vigor do prese -/
theorem Spent_17707 : dateBefore 31 3 2004 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 127/2013 art. 59 (decreto): Considera-se existente uma instalação de incineração ou coincineração de resíduos que se encontre numa das seguintes situações: a) Em funcionamento e autorizada a laborar antes de 28 de dezembro de 2002; b) Autorizada  -/
theorem Spent_17708 : dateBefore 28 12 2004 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 127/2013 art. 116 (decreto): O Plano Nacional de Redução das Emissões das Grandes Instalações de Combustão, previsto no Decreto-Lei n.º 178/2003, de 5 de agosto, alterado pelo Decreto-Lei n.º 60/2012, de 14 de março, mantém-se em vigor até 31 de dez -/
theorem Spent_17709 : dateBefore 31 12 2015 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 167-E/2013 art. 7 (decreto): 1 - Os beneficiários que até 31 de dezembro de 2013 cumpram as condições de atribuição da pensão de velhice nos termos da lei em vigor nessa data, beneficiam do regime legal aplicável naquela data, independentemente do m -/
theorem Spent_17710 : dateBefore 31 12 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 50/2013 art. 12 (decreto): Até 1 de janeiro de 2015, o Serviço de Intervenção nos Comportamentos Aditivos e nas Dependências (SICAD) elabora e apresenta ao membro do Governo responsável pela área da saúde um estudo sobre a aplicação do regime prev -/
theorem Spent_17711 : dateBefore 1 1 2015 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings