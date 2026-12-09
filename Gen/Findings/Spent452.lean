import PtLaw.Basic
import Gen.Acts.S452
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 343/1984 art. 3 (decreto): O pessoal dirigente e técnico de inspecção da Inspecção-Geral de Ensino continuará a receber, até 31 de Dezembro de 1984, a gratificação que lhe vinha sendo atribuída nos termos do disposto no artigo 65.º do Decreto-Lei  -/
theorem Spent_20764 : dateBefore 31 12 1984 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 346/1984 art. 7 (decreto): A Universidade do Minho, durante o período de instalação do Centro, deverá promover a inscrição no seu orçamento de uma verba global destinada ao desenvolvimento deste, a qual será gerida nos termos da lei pelos órgãos c -/
theorem Spent_20765 : dateBefore 17 10 1984 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 358/1984 art. 8 (decreto): 1 - Os regulamentos de carteiras profissionais aprovados ao abrigo do Decreto-Lei n.º 29931, de 15 de Setembro de 1939, mantêm-se em vigor até que sejam revogados ou substituídos, nos termos do n.º 1 do artigo 2.º 2 - A  -/
theorem Spent_20766 : dateBefore 15 9 1939 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings