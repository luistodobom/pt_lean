import PtLaw.Basic
import Gen.Acts.S125
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 44902/1963 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos às obras executadas, por virtude do contrato, mais de 2400000$00 no corrente -/
theorem Spent_18923 : dateBefore 31 12 1965 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 44911/1963 art. 6 (decreto): Na liquidação e cobrança das receitas e no processamento e abono das despesas observar-se-á, durante o período de instalação, o disposto no artigo 9.º do Decreto-Lei n.º 31913, de 12 de Março de 1942. -/
theorem Spent_18924 : dateBefore 12 3 1942 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 44910/1963 art. 2 (decreto): 25000000$00 no ano de 1963; 20000000$00 no ano de 1964; 30000000$00 no ano de 1965; 9819755$50 no ano de 1966. § único. Às importâncias fixadas para cada ano acrescem os saldos dos anos anteriores. Publique-se e cumpra-s -/
theorem Spent_18925 : dateBefore 31 12 1966 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 44912/1963 art. 2 (decreto): Seja qual for o valor dos trabalhos a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos às obras executadas, por virtude de contrato, mais de 500000$00 no corre -/
theorem Spent_18926 : dateBefore 31 12 1964 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 44915/1963 art. 2 (decreto): Seja qual for o valor dos trabalhos a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos às obras executadas, por virtude do contrato, mais de 100000$00 no corre -/
theorem Spent_18927 : dateBefore 31 12 1964 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 44919/1963 art. 2 (decreto): Como consequência da prorrogação a que se refere o artigo anterior, fica a Direcção-Geral dos Edifícios e Monumentos Nacionais autorizada a despender no ano de 1963, com pagamentos relativos à mencionada obra, a quantia  -/
theorem Spent_18928 : dateBefore 31 12 1963 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 44929/1963 art. 2 (decreto): Seja qual for o valor dos trabalhos a realizar, não poderá a Comissão de Construções Hospitalares despender com pagamentos relativos à execução do contrato mais de 3000000$00 no corrente ano, 3000000$00 no ano de 1964 e  -/
theorem Spent_18929 : dateBefore 31 12 1965 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 44929/1963 art. 2 (decreto): Seja qual for o valor dos trabalhos a realizar, não poderá a Comissão de Construções Hospitalares despender com pagamentos relativos à execução do contrato mais de 3000000$00 no corrente ano, 3000000$00 no ano de 1964 e  -/
theorem Spent_18930 : dateBefore 31 12 1965 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 19785/1963 art. 21 (decreto): 2. ... 3. Terão igualmente direito a uma pensão de reforma, calculada nos termos da tabela n.º 3 anexa a este regulamento, os beneficiários ordinários de mais de 60 anos de idade que, tendo exercido a profissão durante p -/
theorem Spent_18931 : dateBefore 29 3 1963 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings