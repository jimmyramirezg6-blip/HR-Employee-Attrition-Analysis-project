# HR Employee Attrition Analysis | PostgreSQL

Análisis de rotación de personal realizado con `PostgreSQL` sobre el dataset `WA_Fn-UseC_-HR-Employee-Attrition.csv`.

## Objetivo

Identificar los principales factores asociados a la renuncia de empleados y detectar los segmentos con mayor riesgo de rotación para orientar acciones de retención.

## Dataset

- Fuente: `WA_Fn-UseC_-HR-Employee-Attrition.csv`
- Registros: `1,470`
- Variables: `35`

## Herramientas

- PostgreSQL
- SQL
- Análisis exploratorio de datos

## Preguntas de negocio

1. ¿Cuál es la rotación general de la empresa?
2. ¿Qué áreas y roles concentran más renuncias?
3. ¿Qué variables están más asociadas a la salida de empleados?
4. ¿Qué patrones ayudan a priorizar acciones de retención?

## Hallazgos principales

### 1. Rotación general en zona de alerta

- La rotación total supera el rango de mercado esperado `10% - 15%`.
- Se registraron `237` salidas, lo que implica un impacto operativo y financiero relevante.

### 2. Segmentos con mayor riesgo

- `Sales` presenta la tasa de rotación más alta por departamento.
- `Sales Representative` es el rol más crítico en rotación relativa.
- `Sales Executive` concentra el mayor volumen de bajas dentro del área de ventas.
- En `Research & Development`, `Laboratory Technician` destaca como foco puntual de riesgo.

### 3. Salario y rotación

- Existe una relación inversa clara entre nivel salarial y rotación.
- Los empleados con salario bajo muestran una tasa de salida mucho mayor que los niveles altos.
- Este patrón sugiere revisar compensación, sobre todo en roles de entrada.

### 4. Antigüedad y retención

- La rotación es mucho mayor en los primeros años de permanencia.
- El tramo de `0-1 años` concentra la mayor fuga de talento.
- Los empleados con más antigüedad muestran mayor estabilidad.

### 5. Horas extra como factor crítico

- `OverTime` es el factor más fuerte asociado a la renuncia.
- Su efecto se intensifica cuando se combina con baja satisfacción, mal balance vida-trabajo y viajes de trabajo.
- Reducir la sobrecarga aparece como la palanca más inmediata de retención.

### 6. Viajes de trabajo y rotación

- Los empleados que viajan por trabajo presentan mayor rotación que quienes no viajan.
- La combinación `BusinessTravel + OverTime` amplifica el riesgo, especialmente en quienes viajan con frecuencia.

### 7. Factores más asociados a la renuncia

Top 5 asociaciones por correlación:

1. `OverTime = Yes`
2. `MaritalStatus = Single`
3. `TotalWorkingYears`
4. `JobLevel`
5. `YearsInCurrentRole`

## Recomendaciones

1. Reducir horas extra como prioridad principal.
2. Intervenir en roles y áreas críticas con mayor rotación.
3. Reforzar onboarding, compensación inicial y seguimiento temprano.

## Conclusión

El análisis muestra que la rotación no depende de una sola variable, sino de la combinación de sobrecarga laboral, antigüedad, nivel del puesto, salario y tipo de rol. La prioridad estratégica debe centrarse en controlar el `OverTime` y atacar los segmentos con mayor exposición al riesgo.

## Nota metodológica

- `Attrition` fue tratado como variable binaria para análisis de correlación.
- Las asociaciones observadas no implican causalidad.
- El análisis se basa únicamente en el dataset proporcionado.

## Autor

Portafolio de análisis de datos enfocado en `People Analytics` y rotación de personal.
