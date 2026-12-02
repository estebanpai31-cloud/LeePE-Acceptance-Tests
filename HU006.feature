Feature: HU006 - Validación del archivo cargado
  Como usuario que carga un contrato
  Quiero que LeePE verifique el formato, tamaño y contenido básico del archivo
  Para saber si puede procesarse correctamente

  Scenario Outline: CA01 - Archivo apto para el análisis
    Given que el usuario ha cargado el documento "<Archivo>"
    When el sistema valida su formato real "<Formato>", tamaño "<Tamano>" y contenido textual
    Then el sistema marca el archivo con estado "<Estado>"
    And habilita el paso hacia la vista previa e inicio del análisis

    Examples:
      | Archivo                     | Formato | Tamano | Estado |
      | Contrato_Servicios_2026.pdf | PDF     | 2.1 MB | Válido |
      | Acuerdo_NDA_EmpresaX.docx   | DOCX    | 850 KB | Válido |

  Scenario Outline: CA02 - Archivo no válido
    Given que el usuario ha intentado cargar el archivo "<Archivo>"
    When el sistema detecta el problema "<CausaRechazo>" durante la validación
    Then el sistema rechaza el archivo y registra el motivo "<CausaRechazo>"
    And muestra el mensaje explicativo "<Mensaje>"

    Examples:
      | Archivo                | CausaRechazo             | Mensaje                                                              |
      | Contrato_Pesado.pdf    | Excede límite de tamaño  | El archivo supera el límite máximo permitido de 10 MB.               |
      | Documento_Escaneado.pdf| Sin texto procesable     | El documento no contiene texto legible para ser analizado.           |
      | Archivo_Renombrado.pdf | Formato real no coincide | El contenido del archivo no corresponde a un documento PDF válido.   |
      | Contrato_Malicioso.docx| Archivo inseguro/dañado  | El archivo está dañado o no supera los controles de seguridad.       |