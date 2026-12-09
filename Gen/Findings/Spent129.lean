import PtLaw.Basic
import Gen.Acts.S129
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 45117/1963 art. 2 (decreto): Os rendimentos de títulos estrangeiros que os contribuintes auferiram no ano de 1962, ou a que teriam direito relativamente a esse ano, estão sujeitos a imposto complementar em 1963, ainda que não tributados em imposto s -/
theorem Spent_18972 : dateBefore 31 12 1962 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 45121/1963 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos às obras executadas, por virtude de contrato, mais de 100000$00 no corrente  -/
theorem Spent_18973 : dateBefore 31 12 1964 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 45122/1963 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos às obras executadas, por virtude de contrato, mais de 250000$00 no corrente  -/
theorem Spent_18974 : dateBefore 31 12 1964 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 45126/1963 art. 2 (decreto): Como consequência da prorrogação a que se refere o artigo anterior, fica a Direcção-Geral dos Edifícios e Monumentos Nacionais autorizada a despender no ano de 1963, com pagamentos relativos à mencionada obra, a quantia  -/
theorem Spent_18975 : dateBefore 31 12 1963 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 45128/1963 art. 2 (decreto): 16000000$00 no ano de 1963; 30000000$00 no ano de 1964; 14000000$00 no ano de 1965; 709986$30 no ano de 1966. § único. Às importâncias fixadas para cada ano acrescem os saldos dos anos anteriores. Publique-se e cumpra-se -/
theorem Spent_18976 : dateBefore 31 12 1966 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 45131/1963 art. 34-A (decreto): "Outros encargos», n.º 1) "Reembolso ao Fundo de Desenvolvimento da Mão-de-Obra das importâncias adiantadas no ano de 1962 para pagamento de subsídios ao pessoal desempregado dos tabacos, nos termos do Decreto-Lei n.º 44 -/
theorem Spent_18977 : dateBefore 31 12 1962 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 45135/1963 art. 2 (decreto): 15000000$00 no ano de 1963; 25000000$00 no ano de 1964; 12000000$00 no ano de 1965; 882613$60 no ano de 1966. § único. Às importâncias fixadas para cada ano acrescem os saldos dos anos anteriores. Publique-se e cumpra-se -/
theorem Spent_18980 : dateBefore 31 12 1966 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 45136/1963 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Comissão Administrativa de Obras da Santa Casa da Misericórdia de Lisboa despender, com pagamentos relativos às obras executadas, por virtude do contrato, mais de  -/
theorem Spent_18981 : dateBefore 31 12 1964 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 45156/1963 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos às obras executadas, por virtude do contrato, mais de 180000$00 no corrente  -/
theorem Spent_18982 : dateBefore 31 12 1964 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 45157/1963 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Comissão Administrativa das Novas Instalações para as Forças Armadas despender com pagamentos relativos às obras executadas, por virtude do contrato, mais de 20000 -/
theorem Spent_18983 : dateBefore 31 12 1964 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings