Feature: HU011 - Consulta del estado del análisis
  Como usuario que ha iniciado un análisis
  Quiero visualizar su estado de procesamiento
  Para saber si el contrato está pendiente, en proceso, completado o presenta un error

  Scenario Outline: CA01 - Presentación del estado actual
    Given que el usuario ha iniciado el análisis del contrato "<Contrato>"
    When el usuario consulta el indicador de progreso en la aplicación
    Then el sistema muestra el estado "<Estado>" y el avance "<Avance>"

    Examples:
      | Contrato                    | Estado     | Avance                                   |
      | Contrato_Servicios_2026.pdf | Pendiente  | En cola para procesamiento               |
      | Acuerdo_NDA_Agencia.docx    | Procesando | Extrayendo cláusulas y evaluando riesgos |

  Scenario Outline: CA02 - Finalización del análisis
    Given que el motor de IA termina de procesar el contrato "<Contrato>"
    When el estado cambia a "Completado"
    Then el sistema registra la fecha de finalización
    And notifica al usuario que los resultados de "<Contrato>" están disponibles para consulta

    Examples:
      | Contrato                    |
      | Contrato_Servicios_2026.pdf |
      | Contrato_Alquiler_Lima.docx |

  Scenario Outline: CA03 - Error recuperable
    Given que el análisis del contrato "<Contrato>" se detuvo por un error recuperable "<Motivo>"
    When el usuario visualiza el estado del análisis
    Then el sistema muestra el estado "Error" y habilita la opción "<Accion>"

    Examples:
      | Contrato               | Motivo                     | Accion            |
      | Contrato_Freelance.pdf | Interrupción de conexión   | Reintentar análisis|
      | Contrato_Mype.docx     | Sobrecarga temporal de NLP | Reintentar análisis|