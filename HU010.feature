Feature: HU010 - Inicio del análisis contractual
  Como usuario que ha cargado un contrato válido
  Quiero iniciar su análisis automatizado
  Para conocer el contenido y los riesgos del documento

  Scenario Outline: CA01 - Inicio correcto del análisis
    Given que el usuario ha cargado y validado el contrato "<Contrato>"
    When el usuario presiona el botón "Iniciar análisis" y confirma la acción
    Then el sistema registra el análisis con estado inicial "<EstadoInicial>"
    And deshabilita el botón de inicio para evitar envíos duplicados

    Examples:
      | Contrato                    | EstadoInicial |
      | Contrato_Servicios_2026.pdf | Pendiente     |
      | Acuerdo_NDA_Agencia.docx    | Pendiente     |

  Scenario Outline: CA02 - Inicio sin condiciones cumplidas
    Given que el usuario intenta iniciar un análisis sobre "<Contrato>"
    And el documento se encuentra en condición "<Condicion>"
    When el usuario presiona "Iniciar análisis"
    Then el sistema impide el inicio del procesamiento
    And muestra el mensaje "<Mensaje>"

    Examples:
      | Contrato              | Condicion               | Mensaje                                                           |
      | Archivo_Sin_Validar.pdf| No validado             | Debe validar el documento antes de iniciar el análisis.           |
      | Contrato_En_Curso.docx | Análisis ya iniciado    | Este contrato ya cuenta con un análisis en proceso.               |
      | Contrato_Limite.pdf    | Límite de plan agotado  | Has alcanzado el límite de análisis disponibles en tu plan actual.|

  Scenario Outline: CA03 - Fallo al iniciar el procesamiento
    Given que el usuario ha confirmado el inicio del análisis para "<Contrato>"
    When ocurre un error técnico "<TipoError>" al enviar el texto al motor de IA y NLP
    Then el sistema registra el fallo y muestra el mensaje "<Mensaje>"

    Examples:
      | Contrato                 | TipoError              | Mensaje                                                            |
      | Contrato_Locacion.pdf    | Tiempo de espera agotado| No se pudo iniciar el análisis por demora del servicio. Reintente. |
      | Contrato_Alquiler.docx   | Motor no disponible    | El servicio de análisis no está disponible temporalmente.          |