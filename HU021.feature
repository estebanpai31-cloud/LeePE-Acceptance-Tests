Feature: HU021 - Filtrado de cláusulas por nivel de riesgo
  Como usuario que consulta los resultados
  Quiero filtrar las cláusulas según su nivel de riesgo
  Para concentrarme primero en las condiciones más importantes

  Scenario Outline: CA01 - Aplicación de filtros
    Given que el contrato analizado tiene cláusulas de distintos niveles de riesgo
    When el usuario selecciona el filtro de nivel "<NivelSeleccionado>"
    Then el sistema actualiza la lista mostrando únicamente las <CantidadEsperada> cláusulas de nivel "<NivelSeleccionado>"

    Examples:
      | NivelSeleccionado | CantidadEsperada |
      | Crítico           | 3                |
      | Advertencia       | 5                |
      | Seguro            | 12               |

  Scenario Outline: CA02 - Combinación y limpieza de filtros
    Given que el usuario está en la vista de cláusulas analizadas
    When el usuario aplica el filtro de nivel "<Nivel>" y la categoría "<Categoria>"
    And luego ejecuta la acción "<AccionFinal>"
    Then el sistema muestra "<Resultado>"

    Examples:
      | Nivel       | Categoria   | AccionFinal      | Resultado                                                |
      | Crítico     | Penalidades | Mantener filtros | Solo cláusulas críticas relacionadas con penalidades     |
      | Advertencia | Ambigua     | Mantener filtros | Solo cláusulas de advertencia marcadas como ambiguas     |
      | Crítico     | Abusiva     | Limpiar filtros  | El listado completo de todas las cláusulas del contrato  |