Feature: HU017 - Clasificación individual de cláusulas
  Como usuario que revisa los resultados
  Quiero que cada cláusula sea clasificada según su nivel de riesgo
  Para distinguir las cláusulas seguras de aquellas que requieren atención

  Scenario Outline: CA01 - Clasificación de las cláusulas
    Given que el análisis del contrato "<Contrato>" ha finalizado
    When el usuario visualiza el listado de cláusulas analizadas
    Then el sistema muestra la cláusula "<Clausula>" con la etiqueta de riesgo "<Nivel>"

    Examples:
      | Contrato                    | Clausula                             | Nivel       |
      | Contrato_Servicios_2026.pdf | Cláusula 4: Penalidad por retraso    | Crítico     |
      | Contrato_Servicios_2026.pdf | Cláusula 7: Renovación automática    | Advertencia |
      | Contrato_Servicios_2026.pdf | Cláusula 1: Identificación de partes | Seguro      |

  Scenario Outline: CA02 - Consulta de la justificación
    Given que el usuario se encuentra en el listado de cláusulas clasificadas
    When el usuario selecciona la cláusula "<Clausula>" para ver su detalle
    Then el sistema despliega la justificación "<Justificacion>" asociada a su nivel de riesgo

    Examples:
      | Clausula                          | Justificacion                                                               |
      | Cláusula 4: Penalidad por retraso | Establece una multa desproporcionada del 40% por cada día de demora.        |
      | Cláusula 7: Renovación automática | Renueva el contrato sin aviso previo si no se notifica con 60 días antes.   |
      | Cláusula 1: Identificación        | Contiene los datos formales estándar sin obligaciones perjudiciales.        |