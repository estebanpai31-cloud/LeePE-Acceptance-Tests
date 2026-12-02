Feature: HU023 - Generación de una redacción alternativa
  Como usuario que desea modificar una cláusula riesgosa
  Quiero obtener una alternativa de redacción formal
  Para proponer un texto contractual más favorable y comprensible

  Scenario Outline: CA01 - Generación de la alternativa
    Given que el usuario ha seleccionado la cláusula riesgosa "<Clausula>"
    When el usuario solicita una redacción alternativa formal
    Then el motor de IA genera una redacción equilibrada conservando el objeto "<Objeto>"
    And registra la alternativa con el enfoque "<Enfoque>"

    Examples:
      | Clausula                                    | Objeto                          | Enfoque                                    |
      | Cláusula 9: Cesión de propiedad intelectual | Licenciamiento de entregables   | Transferencia solo tras pago total         |
      | Cláusula 4: Penalidad por retraso           | Cumplimiento de cronograma      | Tope máximo razonable y periodo de gracia  |

  Scenario Outline: CA02 - Comparación de versiones
    Given que el sistema ha generado una redacción alternativa para "<Clausula>"
    When el usuario accede a la vista comparativa de redacciones
    Then el sistema muestra ambas versiones en paralelo resaltando "<TipoCambio>"
    And permite al usuario ejecutar la acción "<AccionUsuario>"

    Examples:
      | Clausula                                    | TipoCambio                          | AccionUsuario           |
      | Cláusula 9: Cesión de propiedad intelectual | Condición de pago añadida           | Seleccionar alternativa |
      | Cláusula 4: Penalidad por retraso           | Porcentaje de multa reducido        | Seleccionar alternativa |