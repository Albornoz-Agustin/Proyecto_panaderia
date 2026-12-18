# Medidas de Power BI

Estas fórmulas corresponden a las tablas del [esquema del proyecto](../sql/02_esquema_modelo.sql). El [script público de resultados](../sql/01_resultados_publicos.sql) reproduce los agregados mensuales en SQL.

## Resumen mensual

```dax
Ingresos simulados ARS = SUM ( FactResultadoMensual[ingresos] )
Costo modelado de lo vendido ARS = SUM ( FactResultadoMensual[costo_de_lo_vendido] )
Margen modelado ARS = [Ingresos simulados ARS] - [Costo modelado de lo vendido ARS]
Margen modelado sobre ventas = DIVIDE ( [Margen modelado ARS], [Ingresos simulados ARS] )
```

El porcentaje se calcula sobre los importes del contexto filtrado y queda en blanco cuando los ingresos son cero.

## Conciliación mensual

```dax
Gasto de referencia ARS = SUM ( FactConciliacionMensual[gasto_referencia] )
Asignación total piloto ARS = SUM ( FactConciliacionMensual[costo_asignado_total] )
Asignación Local ARS = SUM ( FactConciliacionMensual[costo_asignado_local] )
Diferencia de asignación ARS = SUM ( FactConciliacionMensual[referencia_menos_asignado] )
```

La diferencia es referencia menos asignación total del piloto. La diferencia negativa indica que la asignación modelada superó la referencia para el recurso y el mes seleccionados. Local forma parte del total del piloto.
