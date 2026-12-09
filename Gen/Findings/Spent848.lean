import PtLaw.Basic
import Gen.Acts.S848
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 33/2013 art. 42 (decreto): A contratualização estabelecida para a promoção regional externa com as agências regionais de promoção turística é válida, nos termos contratados, até 31 de dezembro de 2013. -/
theorem Spent_22109 : dateBefore 31 12 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RAR 67/2013 art. 4 (decreto): O presente Protocolo é ratificado pelas Altas Partes Contratantes, e pela República da Croácia na eventualidade de o presente Protocolo não ter entrado em vigor até à data da adesão da República da Croácia à União Europe -/
theorem Spent_22110 : dateBefore 30 6 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 67/2013 art. 1 (decreto): O presente diploma prorroga até 30 de junho de 2013 o prazo para a manutenção transitória na organização interna das Administrações Regionais de Saúde, I.P., das unidades de intervenção local do extinto Instituto da Drog -/
theorem Spent_22111 : dateBefore 30 6 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 67/2013 art. 2 (decreto): 1 - O prazo a que se refere o n.º 1 do artigo 14.º do Decreto-Lei n.º 22/2012, de 30 de janeiro, é prorrogado até 30 de junho de 2013. 2 - O disposto no n.º 2 do artigo 14.º do Decreto-Lei n.º 22/2012, de 30 de janeiro,  -/
theorem Spent_22112 : dateBefore 30 6 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 198/2013 art. 4 (decreto): A isenção referida na presente portaria poderá ser aplicada durante o período compreendido entre os dias 1 de junho até 31 de dezembro de 2013, podendo ser interrompida em qualquer momento. -/
theorem Spent_22113 : dateBefore 31 12 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 202/2013 art. 1 (decreto): No ano de 2013, o período crítico no âmbito do Sistema de Defesa da Floresta Contra Incêndios, vigora de 1 de julho a 30 de setembro, e nele devem ser asseguradas medidas especiais de prevenção contra incêndios florestai -/
theorem Spent_22114 : dateBefore 31 12 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 203/2013 art. 18 (decreto): 1 - O IEFP, I.P. deve no prazo de 60 dias após a entrada em vigor da presente portaria proceder à abertura de candidaturas à medida Vida Ativa por parte das entidades formadoras previstas nas alíneas c) e d) do n.º 1 do  -/
theorem Spent_22115 : dateBefore 31 12 2014 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings