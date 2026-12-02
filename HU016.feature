Feature: HU016 - Visualización del nivel general de riesgo
  Como usuario que ha analizado un contrato
  Quiero visualizar su nivel general de riesgo mediante un semáforo contractual
  Para reconocer rápidamente si el documento contiene condiciones preocupantes

  Scenario Outline: CA01 - Presentación del semáforo contractual
    Given que el usuario ha completado el análisis del contrato "<Contrato>"
    And el documento registra <Criticas> cláusulas críticas y <Advertencias> de advertencia
    When el usuario accede a la pantalla de resultados del análisis
    Then el sistema muestra el semáforo contractual en color "<Color>"
    And presenta la etiqueta de nivel "<NivelRiesgo>" junto con un icono accesible y una explicación breve

    Examples:
      | Contrato                     | Criticas | Advertencias | Color    | NivelRiesgo |
      | Contrato_Servicios_2026.pdf  | 3        | 2            | Rojo     | Crítico     |
      | Acuerdo_NDA_EmpresaX.docx    | 0        | 4            | Amarillo | Advertencia |
      | Contrato_Alquiler_Lima.pdf   | 0        | 0            | Verde    | Seguro      |

  Scenario Outline: CA02 - Resultados todavía no disponibles
    Given que el usuario ha cargado el contrato "<Contrato>"
    And el análisis se encuentra en estado "<Estado>"
    When el usuario intenta visualizar el semáforo contractual
    Then el sistema oculta el semáforo de riesgo
    And muestra el mensaje informativo "<Mensaje>"

    Examples:
      | Contrato                  | Estado     | Mensaje                                                     |
      | Contrato_Freelance.pdf    | Pendiente  | El análisis aún está en cola, espere unos momentos.         |
      | Contrato_Locacion.docx    | Procesando | Estamos analizando tu contrato, los resultados aún no están listos. |
      | Contrato_Danado.pdf       | Error      | No se pudo completar el análisis para calcular el riesgo.   |