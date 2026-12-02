Feature: HU022 - Generación de una contrapropuesta
  Como usuario que detecta una cláusula desfavorable
  Quiero generar una contrapropuesta para esa cláusula
  Para solicitar una condición más equilibrada a la otra parte

  Scenario Outline: CA01 - Generación satisfactoria
    Given que el usuario visualiza la cláusula riesgosa "<Clausula>" con nivel "<NivelRiesgo>"
    When el usuario presiona el botón "Generar contrapropuesta"
    Then el motor de IA genera una propuesta que mitiga el riesgo "<RiesgoDetectado>"
    And el sistema muestra la cláusula original junto con la contrapropuesta "<ResumenPropuesta>" para comparación

    Examples:
      | Clausula                          | NivelRiesgo | RiesgoDetectado                   | ResumenPropuesta                                                   |
      | Cláusula 4: Penalidad por retraso | Crítico     | Multa del 40% diario              | Reducir la penalidad a un 1% diario con tope máximo del 10%.       |
      | Cláusula 8: Retención de pagos    | Crítico     | Retención indefinida sin sustento | Establecer un plazo máximo de 15 días hábiles para aprobar pagos.  |
      | Cláusula 7: Renovación automática | Advertencia | Renovación sin aviso previo       | Requerir confirmación escrita de ambas partes 15 días antes.       |

  Scenario Outline: CA02 - Error durante la generación
    Given que el usuario ha seleccionado la cláusula "<Clausula>" para negociar
    When el usuario presiona "Generar contrapropuesta" y ocurre un fallo "<TipoFallo>"
    Then el sistema detiene el proceso sin guardar propuestas incompletas
    And muestra el mensaje informativo "<Mensaje>"

    Examples:
      | Clausula                         | TipoFallo                 | Mensaje                                                                |
      | Cláusula 9: Propiedad intelectual| Servicio de IA saturado   | No fue posible generar la contrapropuesta en este momento. Reintente.  |
      | Cláusula 12: Resolución          | Texto sin contexto legal  | No hay suficiente información en la cláusula para sugerir un cambio.   |