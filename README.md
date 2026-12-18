# Panadería Pablo | Portfolio BI

Proyecto de Business Intelligence para analizar **el margen mensual del canal Local** y detectar en qué meses y recursos la asignación del piloto se aparta de la referencia.

El caso cubre **8 productos y 12 meses**, de noviembre de 2024 a octubre de 2025. Utiliza **operaciones simuladas**, con precios y costos de referencia constantes en ARS. El margen se calcula respecto del costo modelado de lo vendido.

## Resultados principales

| Indicador | Resultado del escenario |
|---|---:|
| Ingresos simulados | ARS 207.833.285,71 |
| Costo modelado de lo vendido | ARS 113.066.402,46 |
| Margen modelado | ARS 94.766.883,25 |
| Margen sobre ventas | 45,60 % |
| Diferencia de asignación | ARS 56.612.381,02 |

El margen porcentual divide el margen total por los ingresos totales. La diferencia de asignación resta el costo asignado a todo el piloto del gasto de referencia. La parte de Local ya está incluida en la asignación del piloto. La diferencia funciona como control separado del margen y el saldo positivo por sí solo no acredita ahorros.

## Recorrido del proyecto

1. **Excel y Python.** Preparé las fuentes, extraje valores del escenario y verifiqué tipos, claves, cobertura y totales.
2. **SQL Server.** Organicé tres dimensiones y dos tablas de hechos. Validé la carga y concilié los importes con Excel.
3. **Power BI.** Construí un resumen mensual filtrable por mes y producto, y una página de conciliación filtrable por mes y recurso. Contrasté los totales y la propagación de los filtros con SQL.

| Tabla del modelo | Granularidad | Filas |
|---|---|---:|
| DimProducto | Producto | 8 |
| DimMes | Mes | 12 |
| DimRecurso | Recurso o tarifa | 7 |
| FactResultadoMensual | Producto y mes | 96 |
| FactConciliacionMensual | Recurso y mes | 84 |

`DimMes` filtra ambas tablas de hechos. `DimProducto` filtra los resultados y `DimRecurso` filtra la conciliación. Las relaciones son de uno a varios y en una sola dirección.

## Qué podés abrir y ejecutar

| Archivo | Contenido |
|---|---|
| [Dashboard de Power BI](powerbi/Panaderia_BI_Cliente.pbix) | Informe interactivo con el resumen mensual del canal Local y la conciliación mensual por recurso. |
| [Presentación](docs/Panaderia_Pablo_Resultados_y_Conciliacion.pptx) | Cuatro diapositivas con los resultados y un ejemplo de conciliación. |
| [Ficha del proyecto](docs/Ficha_Cliente_Panaderia_Pablo.pdf) | Alcance, indicadores e interpretación en una página. |
| [Agregados mensuales en SQL](sql/01_resultados_publicos.sql) | Script ejecutable en SQL Server. Devuelve los 12 meses y los totales mediante una tabla de variable con datos públicos agregados. |
| [Esquema SQL](sql/02_esquema_modelo.sql) | Estructura de las cinco tablas originales con sus claves. Se puede ejecutar en una base vacía dedicada al portfolio o leer como referencia. |
| [Medidas DAX](powerbi/Medidas_DAX.md) | Fórmulas del modelo original y reglas de interpretación. |

[Descargar el dashboard (.pbix)](https://github.com/Albornoz-Agustin/proyecto_panaderia/raw/refs/heads/main/powerbi/Panaderia_BI_Cliente.pbix)

Abrí el archivo descargado en Power BI Desktop. En **Resumen mensual** podés filtrar los ingresos, el costo modelado y el margen por mes y producto. En **Conciliación mensual** podés filtrar por mes y recurso para comparar el gasto de referencia con la asignación del piloto.

Para comprobar los resultados públicos, abrí `01_resultados_publicos.sql` en SQL Server Management Studio y ejecutalo completo. La primera consulta muestra 12 meses. La segunda devuelve los totales del caso. El script usa una tabla de variable que existe durante la ejecución.

![Resumen de resultados del canal Local](docs/resumen_resultados.png)
