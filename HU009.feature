Feature: HU009 - Reemplazo de un archivo antes del análisis
  Como usuario que ha seleccionado un archivo incorrecto
  Quiero reemplazarlo por otro documento antes de iniciar el análisis
  Para procesar el contrato correcto

  Scenario Outline: CA01 - Reemplazo satisfactorio
    Given que el usuario tiene cargado el archivo temporal "<ArchivoAnterior>" sin análisis iniciado
    When el usuario presiona "Reemplazar archivo" y selecciona el documento válido "<ArchivoNuevo>"
    Then el sistema retira "<ArchivoAnterior>", registra los metadatos de "<ArchivoNuevo>"
    And actualiza la vista previa mostrando únicamente "<ArchivoNuevo>"

    Examples:
      | ArchivoAnterior       | ArchivoNuevo                |
      | Contrato_V1_Error.pdf | Contrato_V2_Final.pdf       |
      | Borrador_NDA.docx     | Acuerdo_NDA_Definitivo.docx |

  Scenario Outline: CA02 - Fallo durante el reemplazo
    Given que el usuario intenta reemplazar "<ArchivoAnterior>" por "<ArchivoFallido>"
    When ocurre el fallo "<TipoFallo>" al validar o subir el nuevo documento
    Then el sistema conserva intacto el archivo "<ArchivoAnterior>"
    And informa al usuario el mensaje "<Mensaje>"

    Examples:
      | ArchivoAnterior       | ArchivoFallido     | TipoFallo             | Mensaje                                                                   |
      | Contrato_V1.pdf       | Imagen_Contrato.png| Formato no compatible | No se pudo reemplazar: el nuevo archivo debe ser PDF o DOCX.              |
      | Acuerdo_NDA.docx      | Archivo_Roto.pdf   | Error de transferencia| Falló la carga del reemplazo; se ha conservado el documento anterior.     |

  Scenario Outline: CA03 - Reemplazo no permitido
    Given que el contrato "<Archivo>" se encuentra en condición "<Condicion>"
    When el usuario intenta ejecutar la acción "Reemplazar archivo"
    Then el sistema impide la sustitución y muestra el mensaje "<Mensaje>"

    Examples:
      | Archivo                 | Condicion              | Mensaje                                                            |
      | Contrato_Analizando.pdf | Análisis en curso      | No se puede reemplazar un documento cuyo análisis ya inició.       |
      | Contrato_Tercero.docx   | Usuario no propietario | No tiene permisos para modificar este documento.                   |