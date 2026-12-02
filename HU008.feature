Feature: HU008 - Eliminación de un archivo antes del análisis 
  Como usuario que ha seleccionado un archivo incorrecto
  Quiero eliminarlo antes de iniciar el análisis
  Para evitar que sea procesado por equivocación

  Scenario Outline: CA01 - Eliminación confirmada
    Given que el usuario propietario visualiza el archivo temporal "<Archivo>" sin análisis iniciado
    When el usuario presiona "Eliminar archivo" y confirma la advertencia en la ventana emergente
    Then el sistema elimina el archivo y sus relaciones temporales
    And limpia la vista previa habilitando nuevamente la carga de un contrato

    Examples:
      | Archivo                  |
      | Borrador_Equivocado.pdf  |
      | Contrato_Antiguo.docx    |

  Scenario Outline: CA02 - Cancelación de la eliminación
    Given que el usuario presionó "Eliminar archivo" sobre "<Archivo>"
    When el usuario presiona "Cancelar" en la ventana de confirmación
    Then el sistema conserva el archivo "<Archivo>" en el almacenamiento temporal
    And mantiene visible su vista previa sin cambios

    Examples:
      | Archivo                     |
      | Contrato_Servicios_2026.pdf |
      | Acuerdo_NDA_EmpresaX.docx   |

  Scenario Outline: CA03 - Eliminación no permitida
    Given que se solicita eliminar el archivo "<Archivo>" bajo la condición "<Condicion>"
    When el usuario intenta confirmar la eliminación
    Then el sistema rechaza la operación y muestra el mensaje "<Mensaje>"

    Examples:
      | Archivo                 | Condicion              | Mensaje                                                            |
      | Contrato_En_Proceso.pdf | Análisis ya iniciado   | No es posible eliminar el archivo porque el análisis ya comenzó.   |
      | Contrato_Ajeno.docx     | Usuario no propietario | No tiene autorización para eliminar este documento.                |
