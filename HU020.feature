Feature: HU020 - Identificación de penalidades contractuales
  Como usuario que revisa un contrato
  Quiero identificar las penalidades y consecuencias del incumplimiento
  Para conocer los posibles riesgos económicos o legales antes de firmar

  Scenario Outline: CA01 - Presentación de penalidades
    Given que el contrato analizado contiene cláusulas sancionadoras
    When el usuario accede a la sección de penalidades contractuales
    Then el sistema muestra la causa "<Causa>", el valor "<Valor>" y la parte afectada "<ParteAfectada>"
    And resalta la penalidad con nivel de prioridad "<Prioridad>"

    Examples:
      | Causa                            | Valor                | ParteAfectada | Prioridad |
      | Retraso en entrega de entregable | 5% diario del total  | Freelancer    | Crítica   |
      | Ruptura de confidencialidad      | S/ 15,000 fijos      | Freelancer    | Crítica   |
      | Demora en pago de factura        | 1% mensual de interés| Contratante   | Media     |

  Scenario Outline: CA02 - Información económica incompleta
    Given que el contrato menciona una penalidad en la "<Clausula>" sin monto ni porcentaje definido
    When el sistema procesa la sección de penalidades
    Then el sistema registra la penalidad con valor "<ValorDetectado>"
    And muestra la advertencia "<Advertencia>"

    Examples:
      | Clausula                        | ValorDetectado | Advertencia                                                       |
      | Cláusula 13: Indemnización      | No especificado| El contrato no fija un tope económico; representa riesgo abierto. |
      | Cláusula 16: Gastos legales     | Variable       | El monto depende de costos judiciales futuros no determinados.    |