import PtLaw.Basic
import Gen.Acts.S651
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 251/1999 art. 2 (decreto): Não sendo possível, em consequência do feriado instituído pelo presente diploma, o cumprimento das obrigações que devessem ser cumpridas até ao dia 31 de Dezembro de 1999 ou nesse mesmo dia, o termo do respectivo prazo d -/
theorem Spent_21453 : dateBefore 31 12 1999 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 252/1999 art. 1 (decreto): A liquidação da Ultrena - Sociedade Portuguesa de Comércio de Automóveis, S. A. (Ultrena, S. A.), é efectuada nos termos da lei, das deliberações da assembleia geral e do disposto nos artigos seguintes, devendo o respect -/
theorem Spent_21454 : dateBefore 31 7 1999 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 253/1999 art. 1 (decreto): A liquidação da Auto-Marinhense - Sociedade Portuguesa de Comércio e Reparação de Automóveis, Lda. (Auto-Marinhense, Lda.), é efectuada nos termos da lei, das deliberações da assembleia geral e do disposto nos artigos se -/
theorem Spent_21455 : dateBefore 30 6 1999 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 256/1999 art. 7 (decreto): 1 - A apresentação das candidaturas é efectuada mediante o preenchimento de formulário adequado, acompanhado de orçamentos ou facturas pró-forma e dos documentos que comprovem o cumprimento das condições de acesso. 2 - A -/
theorem Spent_21456 : dateBefore 30 11 1999 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 271/1999 art. 2 (decreto): É revogado o artigo 5.º do Decreto-Lei n.º 49319, de 25 de Outubro de 1969, sem prejuízo de os benefícios fiscais concedidos no âmbito do contrato de concessão da construção, conservação e exploração de auto-estradas à B -/
theorem Spent_21457 : dateBefore 25 10 1969 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RAR 61/1999 art. 23 (decreto): A presente Convenção será depositada em poder do Secretário-Geral da Organização das Nações Unidas. Até 30 de Junho de 1962 ficará aberta à assinatura dos Estados convidados para a Conferência Diplomática sobre a Protecç -/
theorem Spent_21458 : dateBefore 30 6 1962 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings