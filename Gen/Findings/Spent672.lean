import PtLaw.Basic
import Gen.Acts.S672
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 5-B/2001 art. 5 (decreto): Os menores que em cumprimento de mandado judicial emitido e não cumprido até 31 de Dezembro de 2000 sejam detidos pelas autoridades policiais são apresentados ao juiz para efeitos de reavaliação das circunstâncias que de -/
theorem Spent_21530 : dateBefore 31 12 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 5-B/2001 art. 6 (decreto): 1 - Para os efeitos do disposto nos n.os 2 e 3 do artigo 108.º e do n.º 3 do artigo 59.º, ambos da Lei de Protecção de Crianças e Jovens em Perigo, aprovada pela Lei n.º 147/99, de 1 de Setembro, os serviços de reinserçã -/
theorem Spent_21531 : dateBefore 31 12 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 2/2001 art. 37 (decreto): O presente Acordo está aberto à assinatura de todos os Estados e das outras entidades referidas no n.º 2, alínea b), do artigo 1.º, permanecendo aberto à assinatura na sede da Organização das Nações Unidas durante 12 mes -/
theorem Spent_21532 : dateBefore 4 12 1995 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 22/2001 art. 5 (decreto): Até à entrada em vigor da portaria a que se refere o artigo 43.º do Decreto-Lei n.º 94/98, de 15 de Abril, mantém-se em vigor a Portaria n.º 102/2000, de 24 de Fevereiro. Visto e aprovado em Conselho de Ministros de 23 d -/
theorem Spent_21533 : dateBefore 18 1 2001 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 25/2001 art. 1 (decreto): São prorrogados até 31 de Dezembro de 2001 os períodos de funcionamento em regime de instalação da Escola Superior de Tecnologia de Tomar e da Escola Superior de Gestão de Tomar, criadas pelo Decreto-Lei n.º 96/96, de 17 -/
theorem Spent_21534 : dateBefore 31 12 2001 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings