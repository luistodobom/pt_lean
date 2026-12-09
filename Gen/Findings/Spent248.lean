import PtLaw.Basic
import Gen.Acts.S248
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 283/1972 art. 3 (decreto): 1. A Secretaria de Estado de Urbanismo e Habitação compreende a Direcção-Geral dos Serviços de Urbanização e o Fundo de Fomento da Habitação, e para ela transitam os serviços da Direcção-Geral da Previdência e Habitações -/
theorem Spent_19948 : dateBefore 31 12 1972 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 308/1972 art. 5 (decreto): a) Os funcionários exonerados, demitidos ou cujos contratos sejam dados por findos; b) Os aposentados compulsivamente; c) Os que se encontrem de licença ilimitada, salvo o disposto no n.º 2. 2. Será objecto de regulament -/
theorem Spent_19949 : dateBefore 27 5 1969 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 319/1972 art. 8 (decreto): 1. A compra e venda e o trânsito dos produtos a que se refere este diploma fora da data prevista no artigo 1.º ou sem a autorização a que aludem os artigos seguintes constituem infracção punível nos termos do artigo 33.º -/
theorem Spent_19950 : dateBefore 24 7 1957 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 317/1972 art. 6 (decreto): 1. A Caixa Nacional de Pensões assume, a partir de 1 de Janeiro de 1973, o encargo com a concessão dos benefícios de invalidez, velhice e morte respeitantes aos beneficiários da Caixa de Previdência do Pessoal do Serviço -/
theorem Spent_19951 : dateBefore 31 12 1973 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 326/1972 art. único (decreto): A importância das "Obrigações de fomento ultramarino, 6 por cento, 1969, III Plano de Fomento, l968-1973» a emitir no ano de 1972 pelo Governador-Geral de Moçambique, fixada pelo Decreto n.º 193/72, de 9 de Junho, em 100 -/
theorem Spent_19952 : dateBefore 31 12 1972 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings