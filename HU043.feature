Feature: HNF03 - Accesibilidad visual y legibilidad inclusiva (Usabilidad y Accesibilidad)
  Como usuario con poca experiencia digital o dificultad para distinguir colores
  Quiero que el semáforo y las alertas incluyan texto claro e iconos distintivos
  Para interpretar los riesgos sin confusión

  Scenario Outline: CA01 - Indicadores accesibles no dependientes del color
    Given que el usuario visualiza los resultados de un contrato con riesgo "<NivelRiesgo>"
    When el sistema renderiza el semáforo contractual y las etiquetas de cláusulas
    Then el componente muestra simultáneamente el color "<Color>", el icono "<Icono>" y la etiqueta "<Etiqueta>"
    And cumple con una relación de contraste mínima de "<Contraste>"

    Examples:
      | NivelRiesgo | Color    | Icono            | Etiqueta    | Contraste |
      | Crítico     | Rojo     | Escudo con X     | Crítico     | 4.5:1     |
      | Advertencia | Amarillo | Triángulo alerta | Advertencia | 4.5:1     |
      | Seguro      | Verde    | Check circular   | Seguro      | 4.5:1     |

  Scenario Outline: CA02 - Legibilidad y escalado de texto en pantalla móvil
    Given que el dispositivo del usuario tiene activado el tamaño de fuente "<EscalaFuente>"
    When el usuario navega por la pantalla "<Pantalla>"
    Then el sistema adapta la interfaz sin recortar botones ni superponer textos

    Examples:
      | EscalaFuente | Pantalla               |
      | 150%         | Resultados del análisis|
      | 200%         | Carga de contratos     |