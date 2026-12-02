Feature: HU024 - Edición de la contrapropuesta
  Como usuario que recibe una contrapropuesta automática
  Quiero editar su contenido
  Para adaptarlo a mis necesidades y al contexto de la negociación

  Scenario Outline: CA01 - Guardado de los cambios
    Given que el usuario propietario abrió el editor de la contrapropuesta "<IdPropuesta>"
    When el usuario modifica el texto ingresando "<TextoEditado>" y presiona "Guardar"
    Then el sistema valida el contenido, guarda la versión editada con fecha de modificación
    And conserva la propuesta original sin sobrescribirla

    Examples:
      | IdPropuesta | TextoEditado                                                                 |
      | CP-001      | Se propone un plazo máximo de pago de 10 días hábiles tras conformidad.      |
      | CP-002      | La penalidad diaria no excederá el 0.5% del monto pendiente del entregable.  |

  Scenario Outline: CA02 - Salida con cambios pendientes
    Given que el usuario ha realizado cambios sin guardar en la contrapropuesta "<IdPropuesta>"
    When el usuario intenta salir del editor y elige "<Decision>" en la advertencia
    Then el sistema ejecuta "<Resultado>"

    Examples:
      | IdPropuesta | Decision            | Resultado                                                |
      | CP-001      | Permanecer y guardar| Mantiene al usuario en el editor para guardar cambios    |
      | CP-002      | Descartar cambios   | Cierra el editor y mantiene la última versión guardada   |