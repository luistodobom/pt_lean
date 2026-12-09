import PtLaw.Basic
import Gen.Acts.S816
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 125/2010 art. único (decreto):   dos Prazeres Fidalgo Álvaro Pássaro - Manuel Frederico Tojal de Valsassina Heitor. Promulgado em 5 de de Novembro de de 2010. Publique-se. O Presidente da República,  -/
theorem RepeatedWord_21993 : repeatedWord "  dos Prazeres Fidalgo Álvaro Pássaro - Manuel Frederico Tojal de Valsassina Heitor. Promulgado em 5 de de Novembro de de 2010. Publique-se. O Presidente da República, " "de" := by decide +kernel

/-- DL 125/2010 art. único (decreto):  idalgo Álvaro Pássaro - Manuel Frederico Tojal de Valsassina Heitor. Promulgado em 5 de de Novembro de de 2010. Publique-se. O Presidente da República, Aníbal Cavaco   -/
theorem RepeatedWord_21994 : repeatedWord " idalgo Álvaro Pássaro - Manuel Frederico Tojal de Valsassina Heitor. Promulgado em 5 de de Novembro de de 2010. Publique-se. O Presidente da República, Aníbal Cavaco  " "de" := by decide +kernel

end PtLaw.Findings