Feature: HU025 - Obtención de una contrapropuesta para uso externo
  Como usuario que desea utilizar una contrapropuesta generada
  Quiero copiarla o exportarla
  Para conservarla y compartirla mediante el canal que prefiera

  Scenario Outline: CA01 - Copia de una contrapropuesta
    Given que el usuario propietario visualiza la contrapropuesta "<IdPropuesta>"
    When el usuario presiona el botón "Copiar texto"
    Then el sistema copia el contenido al portapapeles del dispositivo
    And muestra la confirmación "<Mensaje>" registrando la acción de copia

    Examples:
      | IdPropuesta | Mensaje                                     |
      | CP-001      | Contrapropuesta copiada al portapapeles.    |
      | CP-002      | Texto listo para pegar en correo o chat.    |

  Scenario Outline: CA02 - Exportación de contrapropuestas
    Given que el usuario ha seleccionado <Cantidad> contrapropuestas válidas de su contrato
    When el usuario presiona "Exportar seleccionadas" en formato "<Formato>"
    Then el sistema genera el documento incluyendo las cláusulas originales de referencia
    And descarga el archivo "<ArchivoSalida>" registrando la fecha de exportación

    Examples:
      | Cantidad | Formato | ArchivoSalida                   |
      | 1        | PDF     | Contrapropuesta_LeePE_01.pdf    |
      | 3        | DOCX    | Contrapropuestas_LeePE_03.docx  |

  Scenario Outline: CA03 - Obtención no disponible
    Given que el usuario intenta copiar o exportar contrapropuestas bajo la condición "<Condicion>"
    When el usuario ejecuta la acción de obtención externa
    Then el sistema impide la operación y muestra el mensaje "<Mensaje>"

    Examples:
      | Condicion                        | Mensaje                                                             |
      | Ninguna propuesta seleccionada   | Debe seleccionar al menos una contrapropuesta para exportar.        |
      | Fallo al generar documento       | Ocurrió un error al preparar la exportación. Inténtelo nuevamente.  |
      | Propuesta de otro usuario        | No tiene autorización para acceder a esta contrapropuesta.          |