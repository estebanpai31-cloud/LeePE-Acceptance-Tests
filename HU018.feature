Feature: HU018 - Explicación de cláusulas en lenguaje sencillo
  Como usuario sin formación jurídica
  Quiero recibir una explicación sencilla de cada cláusula compleja
  Para comprender su significado sin depender de conocimientos legales especializados

  Scenario Outline: CA01 - Generación de una explicación
    Given que el sistema ha detectado una cláusula compleja "<Clausula>"
    When el usuario abre el detalle de la cláusula
    Then el sistema muestra la explicación en lenguaje cotidiano "<Explicacion>"
    And resalta los términos jurídicos explicados junto con la advertencia orientativa

    Examples:
      | Clausula                                   | Explicacion                                                                    |
      | Cláusula 9: Cesión de propiedad intelectual | Todo lo que crees en este proyecto pasará a ser propiedad exclusiva del cliente. |
      | Cláusula 12: Resolución unilateral         | La empresa puede terminar el contrato en cualquier momento sin pagarte extra.   |
      | Cláusula 15: Jurisdicción y arbitraje      | Si hay un problema legal, se resolverá en un tribunal privado en Lima.         |

  Scenario Outline: CA02 - Comparación con el texto original
    Given que el usuario está leyendo la explicación sencilla de "<Clausula>"
    When el usuario activa la opción "<Accion>"
    Then el sistema muestra la vista "<VistaActiva>" conservando la referencia al fragmento original

    Examples:
      | Clausula                                    | Accion             | VistaActiva                 |
      | Cláusula 9: Cesión de propiedad intelectual | Ver texto original | Texto legal original        |
      | Cláusula 12: Resolución unilateral          | Ver comparativa    | Original vs. Simplificado   |
      | Cláusula 15: Jurisdicción y arbitraje       | Volver a sencillo  | Explicación en lenguaje simple |