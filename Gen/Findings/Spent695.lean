import PtLaw.Basic
import Gen.Acts.S695
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 223/2002 art. 3 (decreto): Os fornecimentos de gasóleo colorido e marcado destinado a aquecimento efectuados até 31 de Dezembro de 2002 poderão continuar a ser consumidos após aquela data, até ao esgotamento das existências em depósito. Visto e ap -/
theorem Spent_21620 : dateBefore 31 12 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 230/2002 art. 2 (decreto): O Instituto Nacional de Intervenção e Garantia Agrícola (INGA) deverá submeter as contas de gerência finais dos organismos mencionados no artigo anterior, para julgamento do Tribunal de Contas, até 15 de Dezembro de 2002 -/
theorem Spent_21621 : dateBefore 15 12 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 230/2002 art. 4 (decreto): 1 - O património residual do Fundo de Abastecimento é transmitido para o Estado, através da Direcção-Geral do Tesouro ou de entidade com competências específicas relativamente aos activos e passivos transmitidos. 2 - Par -/
theorem Spent_21622 : dateBefore 31 10 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 248-A/2002 art. 1 (decreto): 1 - As dívidas de natureza fiscal cujo prazo legal de cobrança termine até 31 de Dezembro de 2002 poderão ser objecto de regularização nos termos constantes do presente diploma. 2 - O presente diploma aplica-se a todas a -/
theorem Spent_21623 : dateBefore 31 12 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 248-A/2002 art. 2 (decreto): 1 - O pagamento, no todo ou em parte, do capital em dívida até 31 de Dezembro de 2002 determina, na parte correspondente, dispensa dos juros de mora e dos juros compensatórios. 2 - O pagamento efectuado nos termos do núm -/
theorem Spent_21624 : dateBefore 31 12 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 248-A/2002 art. 6 (decreto): 1 - O contribuinte poderá beneficiar das condições de regularização do presente diploma, no caso de, até 31 de Dezembro de 2002, antecipar o pagamento, no todo ou em parte, do valor das prestações enquadradas nos regimes -/
theorem Spent_21625 : dateBefore 31 12 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings