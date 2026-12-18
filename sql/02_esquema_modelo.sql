-- Opcional. Ejecutar en una base vacía dedicada al portfolio.
-- Este script contiene la estructura del modelo. Los agregados se consultan con 01_resultados_publicos.sql.
SET XACT_ABORT ON;
IF DB_NAME() <> N'PanaderiaPabloBI_Portfolio'
    THROW 51000, N'Seleccioná una base vacía llamada PanaderiaPabloBI_Portfolio.', 1;
IF EXISTS (
    SELECT 1 FROM sys.objects
    WHERE schema_id = SCHEMA_ID(N'dbo') AND name IN (
        N'DimProducto', N'DimMes', N'DimRecurso', N'FactResultadoMensual', N'FactConciliacionMensual'
    )
)
    THROW 51001, N'Ya existen objetos de destino.', 1;
BEGIN TRANSACTION;

    CREATE TABLE [dbo].[DimProducto] (
        [producto_id] int NOT NULL,
        [codigo_producto] nvarchar(128) NOT NULL,
        [nombre_producto] nvarchar(128) NOT NULL,
        [categoria] nvarchar(128) NOT NULL,
        [unidad] nvarchar(128) NOT NULL,
        [activo] nvarchar(128) NOT NULL,
        CONSTRAINT [PK_DimProducto] PRIMARY KEY ([producto_id])
    );

    CREATE TABLE [dbo].[DimMes] (
        [mes] date NOT NULL,
        [anio] int NOT NULL,
        [mes_numero] int NOT NULL,
        [mes_nombre] nvarchar(128) NOT NULL,
        [anio_mes] nvarchar(128) NOT NULL,
        CONSTRAINT [PK_DimMes] PRIMARY KEY ([mes])
    );

    CREATE TABLE [dbo].[DimRecurso] (
        [tarifa_id] int NOT NULL,
        [recurso] nvarchar(128) NOT NULL,
        CONSTRAINT [PK_DimRecurso] PRIMARY KEY ([tarifa_id])
    );

    CREATE TABLE [dbo].[FactResultadoMensual] (
        [mes] date NOT NULL,
        [producto_id] int NOT NULL,
        [producto] nvarchar(128) NOT NULL,
        [unidad] nvarchar(128) NOT NULL,
        [entrada_local] decimal(26,17) NOT NULL,
        [stock_inicial] decimal(26,17) NOT NULL,
        [cantidad_vendida] decimal(26,17) NOT NULL,
        [stock_final] decimal(26,17) NOT NULL,
        [precio_venta] decimal(26,17) NOT NULL,
        [costo_base_unitario] decimal(26,17) NOT NULL,
        [precio_bolsa_separada] decimal(26,17) NOT NULL,
        [bolsas_separadas] int NOT NULL,
        [valor_stock_inicial] decimal(26,17) NOT NULL,
        [costo_entrada_y_envases] decimal(26,17) NOT NULL,
        [valor_stock_final] decimal(26,17) NOT NULL,
        [ingresos] decimal(26,17) NOT NULL,
        [costo_de_lo_vendido] decimal(26,17) NOT NULL,
        [margen_modelado_ars] decimal(26,17) NOT NULL,
        [margen_sobre_ventas] decimal(26,17) NULL,
        [control_stock] nvarchar(128) NOT NULL,
        [control_costo] nvarchar(128) NOT NULL,
        CONSTRAINT [PK_FactResultadoMensual] PRIMARY KEY ([mes], [producto_id]),
        CONSTRAINT [FK_FactResultadoMensual_DimMes] FOREIGN KEY ([mes]) REFERENCES [dbo].[DimMes] ([mes]),
        CONSTRAINT [FK_FactResultadoMensual_DimProducto] FOREIGN KEY ([producto_id]) REFERENCES [dbo].[DimProducto] ([producto_id])
    );

    CREATE TABLE [dbo].[FactConciliacionMensual] (
        [mes] date NOT NULL,
        [tarifa_id] int NOT NULL,
        [recurso] nvarchar(128) NOT NULL,
        [gasto_referencia] decimal(26,17) NOT NULL,
        [horas_base] decimal(26,17) NOT NULL,
        [tarifa] decimal(26,17) NOT NULL,
        [horas_piloto_total] decimal(26,17) NOT NULL,
        [costo_asignado_total] decimal(26,17) NOT NULL,
        [horas_piloto_local] decimal(26,17) NOT NULL,
        [costo_asignado_local] decimal(26,17) NOT NULL,
        [costo_piloto_otros_canales] decimal(26,17) NOT NULL,
        [referencia_menos_asignado] decimal(26,17) NOT NULL,
        [interpretacion] nvarchar(128) NOT NULL,
        [control_importes] nvarchar(128) NOT NULL,
        CONSTRAINT [PK_FactConciliacionMensual] PRIMARY KEY ([mes], [tarifa_id]),
        CONSTRAINT [FK_FactConciliacionMensual_DimMes] FOREIGN KEY ([mes]) REFERENCES [dbo].[DimMes] ([mes]),
        CONSTRAINT [FK_FactConciliacionMensual_DimRecurso] FOREIGN KEY ([tarifa_id]) REFERENCES [dbo].[DimRecurso] ([tarifa_id])
    );

COMMIT TRANSACTION;
