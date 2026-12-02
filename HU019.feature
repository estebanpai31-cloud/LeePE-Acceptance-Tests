Feature: HU019 - Detección de cláusulas abusivas o ambiguas
  Como usuario que necesita proteger sus intereses
  Quiero que LeePE identifique cláusulas potencialmente abusivas o ambiguas
  Para evitar aceptar condiciones que puedan perjudicarme

  Scenario Outline: CA01 - Presentación de una alerta contractual
    Given que el motor de IA y NLP ha procesado las cláusulas del contrato
    When el sistema detecta una condición de tipo "<Categoria>" en la "<Clausula>"
    Then el sistema muestra una alerta visual de categoría "<Categoria>"
    And presenta el motivo "<Motivo>" con el sustento normativo "<Normativa>"

    Examples:
      | Clausula                         | Categoria     | Motivo                                                       | Normativa                  |
      | Cláusula 8: Retención de pagos   | Abusiva       | Permite retener el pago indefinidamente sin justificación.   | Art. 1333 Código Civil     |
      | Cláusula 10: Alcance del servicio| Ambigua       | Usa términos vagos como "tareas adicionales según necesidad".| Principio de buena fe      |
      | Cláusula 14: Plazo de entrega    | Contradictoria| Indica 15 días en el título y 5 días hábiles en el párrafo.  | Revisión de consistencia   |

  Scenario Outline: CA02 - Evidencia insuficiente
    Given que el sistema evalúa la "<Clausula>" con redacción incompleta o contexto limitado
    When el nivel de confianza del motor es "<Confianza>"
    Then el sistema marca la cláusula como "<EstadoAlerta>"
    And recomienda al usuario "<Recomendacion>"

    Examples:
      | Clausula                     | Confianza | EstadoAlerta       | Recomendacion                                          |
      | Cláusula 6: Anexo técnico    | Baja      | Revisión sugerida  | Verificar el anexo externo no incluido en el archivo.  |
      | Cláusula 11: Otros acuerdos  | Muy baja  | Evidencia limitada | Solicitar una segunda opinión jurídica para confirmar. |