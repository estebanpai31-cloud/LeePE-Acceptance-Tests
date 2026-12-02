Feature: HU005 - Carga de un contrato en formato compatible
  Como usuario que necesita revisar un contrato
  Quiero cargar un archivo en formato PDF o Word
  Para analizarlo sin transcribir manualmente su contenido

  Scenario Outline: CA01 - Carga satisfactoria de un PDF
    Given que el usuario ha iniciado sesión y se encuentra en la pantalla de carga de contratos
    When el usuario selecciona el archivo PDF "<Archivo>" de tamaño "<Tamano>" y presiona "Subir Contrato"
    Then el sistema extrae el texto del documento y registra sus metadatos
    And muestra el estado de carga "<Estado>" junto con los datos del archivo

    Examples:
      | Archivo                     | Tamano | Estado          |
      | Contrato_Servicios_2026.pdf | 1.8 MB | Carga exitosa   |
      | Acuerdo_NDA_EmpresaX.pdf    | 450 KB | Carga exitosa   |

  Scenario Outline: CA02 - Carga satisfactoria de un DOCX
    Given que el usuario ha iniciado sesión y se encuentra en la pantalla de carga de contratos
    When el usuario selecciona el archivo Word "<Archivo>" de tamaño "<Tamano>" y presiona "Subir Contrato"
    Then el sistema extrae el texto y las secciones del documento
    And muestra el estado de carga "<Estado>" habilitando la vista previa

    Examples:
      | Archivo                     | Tamano | Estado          |
      | Contrato_Alquiler_Lima.docx | 920 KB | Carga exitosa   |
      | Contrato_Locacion_2026.docx | 2.4 MB | Carga exitosa   |

  Scenario Outline: CA03 - Error durante la carga o extracción
    Given que el usuario se encuentra en la pantalla de carga de contratos
    When el usuario intenta subir el archivo "<Archivo>" con condición "<Condicion>"
    Then el sistema cancela la carga y no registra el documento
    And muestra el mensaje de error "<Mensaje>"

    Examples:
      | Archivo                 | Condicion               | Mensaje                                                                 |
      | Contrato_Foto.jpg       | Formato no compatible   | Formato no permitido. Solo se aceptan archivos PDF o DOCX.              |
      | Archivo_Corrupto.pdf    | Archivo dañado          | No se pudo extraer el texto del documento. Verifique que no esté dañado.|
      | Contrato_Sin_Red.docx   | Fallo de transferencia  | Error de conexión durante la carga. Inténtelo nuevamente.               |
