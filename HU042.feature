Feature: HNF02 - Cifrado y confidencialidad de documentos (Seguridad)
  Como usuario que sube contratos confidenciales
  Quiero que mis archivos y datos viajen y se almacenen cifrados sin usarse para entrenar modelos públicos
  Para proteger mi privacidad y propiedad intelectual

  Scenario Outline: CA01 - Cifrado en tránsito y en reposo
    Given que el usuario carga el contrato confidencial "<Contrato>" desde la aplicación móvil
    When el archivo es transmitido al servidor y almacenado en la base de datos
    Then la transferencia utiliza el protocolo "<ProtocoloTransito>"
    And el archivo se guarda cifrado bajo el estándar "<EstandarReposo>"

    Examples:
      | Contrato                    | ProtocoloTransito | EstandarReposo |
      | Acuerdo_NDA_EmpresaX.pdf    | HTTPS / TLS 1.3   | AES-256        |
      | Contrato_Servicios_2026.docx| HTTPS / TLS 1.3   | AES-256        |

  Scenario Outline: CA02 - Aislamiento frente a entrenamiento externo
    Given que el usuario tiene la preferencia de privacidad "<Preferencia>" activa
    When el motor de IA y NLP procesa el contrato "<Contrato>"
    Then el sistema ejecuta el análisis en entorno aislado con política "<PoliticaUso>"
    And impide que el texto sea enviado para entrenar modelos públicos

    Examples:
      | Preferencia              | Contrato                 | PoliticaUso              |
      | No entrenar modelos IA   | Contrato_Confidencial.pdf| Zero Data Retention      |
      | Privacidad estricta      | Acuerdo_Socios.docx      | Solo inferencia aislada  |