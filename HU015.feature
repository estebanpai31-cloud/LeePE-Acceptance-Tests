Feature: HU015 - Identificación de datos contractuales relevantes
  Como usuario que analiza un contrato
  Quiero identificar fechas, importes, plazos y condiciones de pago relevantes
  Para conocer los compromisos económicos y temporales del acuerdo

  Scenario Outline: CA01 - Presentación de datos relevantes
    Given que el sistema ha extraído y normalizado los datos clave de "<Contrato>"
    When el usuario consulta el "Resumen contractual"
    Then el sistema muestra el dato "<TipoDato>" con el valor "<Valor>" en la sección "<Seccion>"

    Examples:
      | Contrato                    | Seccion   | TipoDato           | Valor                  |
      | Contrato_Servicios_2026.pdf | Económica | Importe total      | S/ 4,500.00            |
      | Contrato_Servicios_2026.pdf | Económica | Condición de pago  | 50% inicio, 50% cierre |
      | Contrato_Servicios_2026.pdf | Temporal  | Fecha de inicio    | 01/12/2026             |
      | Contrato_Servicios_2026.pdf | Temporal  | Plazo de ejecución | 60 días calendario     |

  Scenario Outline: CA02 - Datos ausentes o contradictorios
    Given que el contrato "<Contrato>" presenta inconsistencias en "<Campo>"
    When el usuario visualiza el "Resumen contractual"
    Then el sistema muestra una alerta de inconsistencia de tipo "<TipoAlerta>" con el detalle "<Detalle>"

    Examples:
      | Contrato                  | Campo            | TipoAlerta     | Detalle                                                         |
      | Contrato_Sin_Fecha.pdf    | Fecha de pago    | Dato ausente   | El contrato no indica la fecha límite para efectuar el pago.    |
      | Contrato_Montos_Mix.docx  | Importe mensual  | Contradicción  | Indica S/ 2,000 en la cláusula 3 y S/ 2,500 en el anexo de pago.|