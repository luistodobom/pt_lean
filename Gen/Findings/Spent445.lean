import PtLaw.Basic
import Gen.Acts.S445
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 157/1984 art. 1 (decreto): 5 - Relativamente aos contratos de exportação a que se refere o número anterior, é fixada a data de 31 de Maio de 1984 como data limite para emissão de boletins de exportação de toros e estilhas de pinho, devendo as resp -/
theorem Spent_20751 : dateBefore 31 5 1984 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 171/1984 art. 6 (decreto): 2 - A taxa de juro nominal anual relativa aos juros a vencer nos anos de 1986 e seguintes será a correspondente à taxa básica de desconto do Banco de Portugal em vigor no primeiro dia de cada período anual de contagem de -/
theorem Spent_20752 : dateBefore 31 12 1986 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 173/1984 art. 4 (decreto): Pela cessação da concessão ora operada não será devida indemnização, salvo quanto ao valor das benfeitorias, necessárias ou úteis, que o concessionário haja efectuado, até 28 de Janeiro de 1978, estrita e directamente pa -/
theorem Spent_20753 : dateBefore 28 1 1978 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings