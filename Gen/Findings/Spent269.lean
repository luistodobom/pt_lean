import PtLaw.Basic
import Gen.Acts.S269
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 13/1974 art. 134 (decreto): O limite de idade para o exercício da função pública em qualquer quadro ultramarino é o de 65 anos, mas a Administração pode excepcionalmente permitir que continuem na actividade do serviço, até aos 70 anos, os funcionár -/
theorem Spent_20074 : dateBefore 8 1 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 16/1974 art. 12 (decreto): A fim de as companhias Ocidental, Amoco e Iberian terem tempo suficiente para completar as suas operações farmout de acordo com o contrato e participarem em trabalhos adicionais de prospecção, pesquisa e desenvolvimento  -/
theorem Spent_20076 : dateBefore 31 12 1977 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 30/1974 art. 4 (decreto): 2. Todos os organismos que há três ou mais anos recebam quantias ao abrigo de despachos de quotização obrigatória deverão, caso tenham interesse, apresentar até 30 de Junho do corrente ano o requerimento a que se refere  -/
theorem Spent_20077 : dateBefore 23 1 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 32/1974 art. 1 (decreto): 1. As taxas e emolumentos cobrados pela Repartição do Comércio da Direcção-Geral do Comércio, incluídas na tabela I, anexa ao Decreto n.º 7868, de 5 de Dezembro de 1921, passam a ser as constantes da tabela anexa ao pres -/
theorem Spent_20078 : dateBefore 5 12 1921 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 63/1974 art. único (decreto): 2. Durante o referido período mantêm-se as condições de provimento e acesso de pessoal de administração fixadas pelo despacho ministerial publicado no Diário do Governo, 2.ª série, de 31 de Dezembro de 1970, não se alter -/
theorem Spent_20080 : dateBefore 8 2 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings