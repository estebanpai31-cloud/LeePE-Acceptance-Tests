Feature: HNF01 - Tiempo de respuesta del análisis automatizado (Rendimiento)
  Como usuario con presión de tiempo
  Quiero que el análisis automatizado de mi contrato finalice en menos de 5 minutos
  Para tomar una decisión rápida antes de firmar

  Scenario Outline: CA01 - Procesamiento dentro del tiempo objetivo
    Given que el usuario carga un contrato válido "<Contrato>" de <Paginas> páginas
    When el usuario inicia el análisis automatizado en horario de carga "<Carga>"
    Then el sistema completa el análisis y muestra el semáforo en un tiempo menor o igual a <TiempoMaximoSeg> segundos

    Examples:
      | Contrato                   | Paginas | Carga  | TiempoMaximoSeg |
      | Acuerdo_NDA_Corto.pdf      | 3       | Normal | 60              |
      | Contrato_Servicios_2026.pdf| 12      | Normal | 180             |
      | Contrato_Extenso_Mype.docx | 25      | Alta   | 300             |

  Scenario Outline: CA02 - Gestión de demoras por documentos extensos
    Given que el análisis del contrato "<Contrato>" supera los <TiempoUmbralSeg> segundos de procesamiento
    When el usuario permanece en la pantalla de estado
    Then el sistema mantiene la conexión activa sin cerrar la sesión
    And muestra el aviso "<Aviso>" indicando que notificará al finalizar

    Examples:
      | Contrato                   | TiempoUmbralSeg | Aviso                                                                    |
      | Contrato_Corporativo.pdf   | 180             | El documento es extenso; te notificaremos apenas terminen los resultados.|