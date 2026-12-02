Feature: HU014 - Identificación de derechos y obligaciones
  Como usuario que revisa un contrato
  Quiero identificar los derechos y obligaciones de cada parte
  Para comprender qué puedo exigir y qué debo cumplir

  Scenario Outline: CA01 - Clasificación por parte contractual
    Given que el contrato "<Contrato>" ha sido analizado
    When el usuario ingresa a la sección "Derechos y obligaciones"
    Then el sistema agrupa el elemento "<Descripcion>" bajo la categoría "<Tipo>" para la parte "<Parte>"

    Examples:
      | Contrato                    | Parte       | Tipo       | Descripcion                                      |
      | Contrato_Servicios_2026.pdf | Locador     | Obligación | Entregar los avances semanales cada viernes      |
      | Contrato_Servicios_2026.pdf | Locador     | Derecho    | Recibir el pago dentro de los 5 días de aprobado |
      | Contrato_Servicios_2026.pdf | Contratante | Obligación | Brindar acceso a los servidores de prueba        |

  Scenario Outline: CA02 - Consulta del texto de origen
    Given que el usuario está revisando un elemento en "Derechos y obligaciones"
    When el usuario selecciona la opción "Ver texto original" del ítem "<Descripcion>"
    Then el sistema resalta el fragmento exacto en la "<ClausulaOrigen>" del contrato

    Examples:
      | Descripcion                                      | ClausulaOrigen |
      | Entregar los avances semanales cada viernes      | Cláusula 4.2   |
      | Recibir el pago dentro de los 5 días de aprobado | Cláusula 6.1   |