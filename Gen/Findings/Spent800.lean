import PtLaw.Basic
import Gen.Acts.S800
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- LO 2/2010 art. 22 (decreto): A presente lei vigora até 31 de Dezembro de 2013. Aprovada em 20 de Maio de 2010. O Presidente da Assembleia da República, Jaime Gama. Promulgada em 7 de Junho de 2010. Publique-se. O Presidente da República, Aníbal Cava -/
theorem Spent_21968 : dateBefore 31 12 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 326/2010 art. 1 (decreto): 1 - Os preços dos cuidados de saúde e de apoio social, prestados nas unidades de internamento e ambulatório da Rede Nacional de Cuidados Continuados Integrados (RNCCI), a praticar no ano de 2010 constam da tabela em anex -/
theorem Spent_21969 : dateBefore 31 12 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 326/2010 art. 3 (decreto): O n.º 5 do artigo 6.º do Despacho Normativo n.º 34/2007, de 19 de Setembro, é suspenso durante o ano de 2010, não ocorrendo a actualização de rendimentos aí prevista. -/
theorem Spent_21970 : dateBefore 31 12 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 342-A/2010 art. 5 (decreto): 1 - A presente portaria vigora durante os períodos fixados na portaria n.º 267/2010, de 16 de Abril, como época balnear para cada praia no ano de 2010. 2 - O disposto no artigo anterior vigora até 17 de Outubro de 2010.  -/
theorem Spent_21971 : dateBefore 31 12 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 353/2010 art. 3 (decreto): 1 - Sem prejuízo do disposto nas alíneas a) e b) do artigo anterior, às candidaturas ao PQE apresentadas até ao dia 30 de Junho de 2010 aplica-se o regime jurídico previsto na Portaria n.º 126/2010, de 1 de Março, e na P -/
theorem Spent_21972 : dateBefore 30 6 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings