Feature: HU013 - Identificación del objeto del contrato
  Como usuario que necesita entender un contrato
  Quiero conocer el objeto principal del acuerdo
  Para comprender con claridad qué servicio, bien o compromiso se está contratando

  Scenario Outline: CA01 - Objeto contractual identificado
    Given que el sistema ha localizado la sección del objeto en "<Contrato>"
    When el usuario consulta la sección "Objeto del contrato"
    Then el sistema muestra el resumen "<ResumenObjeto>"
    And permite abrir el fragmento original "<Referencia>"

    Examples:
      | Contrato                    | ResumenObjeto                                                    | Referencia |
      | Contrato_Servicios_2026.pdf | Desarrollo de aplicación móvil en Flutter por un plazo de 3 meses| Cláusula 2 |
      | Contrato_Alquiler_Lima.docx | Arrendamiento de departamento amoblado para uso de vivienda      | Cláusula 1 |
      | Acuerdo_NDA_Agencia.pdf     | Protección de información confidencial sobre clientes y código   | Cláusula 3 |

  Scenario Outline: CA02 - Objeto contractual no determinado
    Given que el contrato "<Contrato>" no especifica claramente el servicio o bien acordado
    When el usuario accede a la sección "Objeto del contrato"
    Then el sistema muestra el estado "<Estado>" y el aviso "<Aviso>"

    Examples:
      | Contrato                 | Estado          | Aviso                                                              |
      | Anexo_Incompleto.pdf     | No determinado  | No se encontró una cláusula clara que defina el objeto del acuerdo.|
      | Documento_Generico.docx  | Ambiguo         | El objeto del contrato es impreciso; revise el documento original. |