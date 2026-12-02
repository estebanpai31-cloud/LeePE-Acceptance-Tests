Feature: HU012 - Identificación de las partes contractuales
  Como usuario que revisa un contrato
  Quiero identificar a las partes que intervienen en el acuerdo
  Para comprobar quiénes adquieren derechos y obligaciones

  Scenario Outline: CA01 - Partes identificadas
    Given que el análisis del contrato "<Contrato>" se ha completado
    When el usuario abre la sección "Partes contractuales"
    Then el sistema muestra al participante "<NombreParte>" con el rol "<Rol>" y confianza "<Confianza>"

    Examples:
      | Contrato                    | NombreParte            | Rol          | Confianza |
      | Contrato_Servicios_2026.pdf | TechSolutions S.A.C.   | Contratante  | Alta      |
      | Contrato_Servicios_2026.pdf | Carlos Mendoza Quispe  | Locador      | Alta      |
      | Contrato_Alquiler_Lima.docx | Inversiones Lima S.A.  | Arrendador   | Media     |

  Scenario Outline: CA02 - Información insuficiente
    Given que el contrato "<Contrato>" presenta datos incompletos o ambiguos sobre las partes
    When el usuario consulta la sección "Partes contractuales"
    Then el sistema resalta el campo "<CampoFaltante>" con estado "<EstadoDeteccion>"
    And advierte al usuario que verifique los datos en el documento original

    Examples:
      | Contrato                 | CampoFaltante       | EstadoDeteccion |
      | Borrador_Sin_Nombres.pdf | Nombre del locador  | No identificado |
      | Acuerdo_Informal.docx    | Rol de la contraparte| Baja confianza  |