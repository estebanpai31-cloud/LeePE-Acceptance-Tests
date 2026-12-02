Feature: HNF04 - Disponibilidad y recuperación ante fallos (Disponibilidad)
  Como usuario que necesita revisar un contrato en cualquier momento
  Quiero que la plataforma mantenga una alta disponibilidad y recuperación controlada ante caídas
  Para no perder mi avance

  Scenario Outline: CA01 - Operación continua dentro del SLA
    Given que la plataforma LeePE se encuentra en operación normal durante el periodo "<Periodo>"
    When se monitorea la disponibilidad del servicio de carga y análisis
    Then el tiempo de actividad del sistema es igual o superior a "<DisponibilidadMinima>"

    Examples:
      | Periodo          | DisponibilidadMinima |
      | Mensual          | 99.5%                |
      | Horario laboral  | 99.9%                |

  Scenario Outline: CA02 - Recuperación y preservación de estado tras caída temporal
    Given que el usuario tenía el proceso "<Proceso>" en curso sobre "<Contrato>"
    When ocurre una interrupción temporal del servidor de <DuracionSeg> segundos y el servicio se restablece
    Then el sistema conserva el documento y el estado previo sin pérdida de datos
    And permite al usuario "<AccionRecuperacion>"

    Examples:
      | Proceso                 | Contrato                    | DuracionSeg | AccionRecuperacion           |
      | Análisis automatizado   | Contrato_Servicios_2026.pdf | 30          | Reanudar consulta de estado  |
      | Edición contrapropuesta | Acuerdo_NDA_EmpresaX.docx   | 45          | Recuperar borrador guardado  |