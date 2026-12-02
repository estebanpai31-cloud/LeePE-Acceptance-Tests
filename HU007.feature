Feature: HU007 - Visualización previa del contrato
  Como usuario que ha cargado un contrato
  Quiero visualizar una vista previa del documento
  Para confirmar que he seleccionado el archivo correcto antes de analizarlo

  Scenario Outline: CA01 - Presentación de la vista previa
    Given que el usuario propietario ha cargado y validado el contrato "<Archivo>"
    When el usuario accede a la pantalla de vista previa del documento
    Then el sistema muestra los metadatos "<Formato>", "<Tamano>" y el contenido inicial del contrato
    And habilita los controles de desplazamiento, ampliación, confirmación y reemplazo

    Examples:
      | Archivo                     | Formato | Tamano |
      | Contrato_Servicios_2026.pdf | PDF     | 2.1 MB |
      | Contrato_Alquiler_Lima.docx | DOCX    | 920 KB |

  Scenario Outline: CA02 - Acceso no autorizado
    Given que existe un documento temporal "<IdDocumento>" perteneciente a "<Propietario>"
    When el usuario "<UsuarioSolicitante>" intenta abrir la vista previa de "<IdDocumento>"
    Then el sistema bloquea el acceso y no muestra el contenido del contrato
    And presenta el mensaje "<Mensaje>"

    Examples:
      | IdDocumento | Propietario    | UsuarioSolicitante | Mensaje                                             |
      | DOC-1042    | antony@mail.pe | otro@mail.pe       | No tiene permisos para visualizar este documento.   |
      | DOC-1089    | carlos@mail.pe | invitado_sin_sesion| Debe iniciar sesión como propietario del documento. |