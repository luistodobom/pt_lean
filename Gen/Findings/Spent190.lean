import PtLaw.Basic
import Gen.Acts.S190
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 48188/1967 art. 1 (decreto): Até 1 de Janeiro de 1972 os direitos de importação das mercadorias constantes da lista anexa ao presente diploma serão reduzidos ao nível indicado na referida lista, quando originárias dos países que beneficiem da cláusu -/
theorem Spent_19657 : dateBefore 1 1 1972 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 48190/1967 art. 58 (decreto): Nos primeiros quinze dias de Janeiro e Julho serão organizados, com referência a 31 de Dezembro e 30 de Junho, mapas demonstrativos da classificação de comportamento de todo o pessoal, os quais serão afixados nos respect -/
theorem Spent_19658 : dateBefore 30 6 1968 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 48209/1968 art. 83 (decreto): a) Apreciação e discussão dos trabalhos científicos do candidato por dois membros do júri, durante o tempo mínimo de uma hora e máximo de hora e meia; b) Lição de uma hora sobre assunto escolhido pelo candidato, seguida  -/
theorem Spent_19659 : dateBefore 19 1 1968 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 48214/1968 art. 1 (decreto): Os certificados de aforro emitidos ou a emitir, ao abrigo do artigo 14.º do Decreto-Lei n.º 43453, de 30 de Dezembro de 1960, poderão ser reembolsados ou convertidos em renda vitalícia por valor inferior, igual ou superi -/
theorem Spent_19660 : dateBefore 30 12 1960 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 48225/1968 art. 2 (decreto): Em 1 de Julho de 1967, redução de 30 por cento; Em 31 de Dezembro de cada ano, com início em 1968, reduções anuais de 10 por cento, até completa eliminação dos direitos que subsistirem em 31 de Dezembro de 1974. -/
theorem Spent_19661 : dateBefore 31 12 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings