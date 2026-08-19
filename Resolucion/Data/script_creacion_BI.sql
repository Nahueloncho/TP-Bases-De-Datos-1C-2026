USE [GD1C2026]
GO
--FUNCION PARA ABSTRAER CALCULO DEL CUATRIMESTRE
CREATE FUNCTION SELECT_FROM_UTN.BI_getCuatrimestre(@mes INT)
RETURNS INT
AS
BEGIN
    DECLARE @cuatrimestre INT
    SET @cuatrimestre = (@mes - 1) / 4 + 1
    RETURN @cuatrimestre
END
GO


-- CREACIÓN DE TABLAS DIMENSIONALES


CREATE TABLE SELECT_FROM_UTN.BI_dim_tiempo (
    tiempo_id           INT IDENTITY PRIMARY KEY,
    tiempo_anio         INT NOT NULL,
    tiempo_mes          INT NOT NULL,
    tiempo_cuatrimestre INT NOT NULL
)
GO

CREATE TABLE SELECT_FROM_UTN.BI_dim_temporada (
    temporada_id          INT IDENTITY PRIMARY KEY,
    temporada_nombre      NVARCHAR(50)  NOT NULL UNIQUE,
    temporada_mes_inicio  INT           NOT NULL,
    temporada_mes_fin     INT           NOT NULL
)
GO


CREATE TABLE SELECT_FROM_UTN.BI_dim_rango_etario_cliente (
    rango_cliente_id      INT IDENTITY PRIMARY KEY,
    rango_cliente_nombre  NVARCHAR(100) NOT NULL UNIQUE,
    rango_cliente_edad_min INT NOT NULL,
    rango_cliente_edad_max INT NOT NULL
)
GO


CREATE TABLE SELECT_FROM_UTN.BI_dim_rango_etario_agente (
    rango_agente_id       INT IDENTITY PRIMARY KEY,
    rango_agente_nombre   NVARCHAR(100) NOT NULL UNIQUE,
    rango_agente_edad_min INT NOT NULL,
    rango_agente_edad_max INT NOT NULL
)
GO

CREATE TABLE SELECT_FROM_UTN.BI_dim_canal_venta (
    canal_id      INT IDENTITY PRIMARY KEY,
    canal_nombre  NVARCHAR(255) NOT NULL UNIQUE
)
GO

CREATE TABLE SELECT_FROM_UTN.BI_dim_tipo_servicio (
    tipo_servicio_id      INT IDENTITY PRIMARY KEY,
    tipo_servicio_nombre  NVARCHAR(100) NOT NULL UNIQUE
)
GO

CREATE TABLE SELECT_FROM_UTN.BI_dim_estado_propuesta (
    estado_id      INT IDENTITY PRIMARY KEY,
    estado_nombre  NVARCHAR(255) NOT NULL UNIQUE
)
GO

-- DIMENSION ADICIONAL 

CREATE TABLE SELECT_FROM_UTN.BI_dim_aspecto_encuesta (
    aspecto_id      INT IDENTITY PRIMARY KEY,
    aspecto_nombre  NVARCHAR(255) NOT NULL UNIQUE
)
GO



-- CREACIÓN DE TABLAS DE HECHOS

CREATE TABLE SELECT_FROM_UTN.BI_hechos_venta (
    tiempo_id           INT NOT NULL REFERENCES SELECT_FROM_UTN.BI_dim_tiempo(tiempo_id),
    temporada_id        INT NOT NULL REFERENCES SELECT_FROM_UTN.BI_dim_temporada(temporada_id),
    canal_id            INT NOT NULL REFERENCES SELECT_FROM_UTN.BI_dim_canal_venta(canal_id),
    tipo_servicio_id    INT NOT NULL REFERENCES SELECT_FROM_UTN.BI_dim_tipo_servicio(tipo_servicio_id),
    rango_cliente_id    INT NOT NULL REFERENCES SELECT_FROM_UTN.BI_dim_rango_etario_cliente(rango_cliente_id),
    rango_agente_id     INT NOT NULL REFERENCES SELECT_FROM_UTN.BI_dim_rango_etario_agente(rango_agente_id),

    cantidad_ventas     INT NOT NULL,
    importe_total       DECIMAL(18,2) NOT NULL,

    PRIMARY KEY (
        tiempo_id,
        temporada_id,
        canal_id,
        tipo_servicio_id,
        rango_cliente_id,
        rango_agente_id
    )
)
GO




CREATE TABLE SELECT_FROM_UTN.BI_hechos_solicitud (
    tiempo_id               INT NOT NULL REFERENCES SELECT_FROM_UTN.BI_dim_tiempo(tiempo_id),
    temporada_id            INT NOT NULL REFERENCES SELECT_FROM_UTN.BI_dim_temporada(temporada_id),
    rango_cliente_id        INT NOT NULL REFERENCES SELECT_FROM_UTN.BI_dim_rango_etario_cliente(rango_cliente_id),
    rango_agente_id         INT NOT NULL REFERENCES SELECT_FROM_UTN.BI_dim_rango_etario_agente(rango_agente_id),

    cantidad_solicitudes INT NOT NULL,
    presupuesto_total DECIMAL(18,2) NOT NULL,
    dias_anticipacion_total INT NOT NULL

    PRIMARY KEY (
        tiempo_id,
        temporada_id,
        rango_cliente_id,
        rango_agente_id
    )
)
GO
CREATE TABLE SELECT_FROM_UTN.BI_hechos_encuesta (
    tiempo_id               INT NOT NULL REFERENCES SELECT_FROM_UTN.BI_dim_tiempo(tiempo_id),
    aspecto_id              INT NOT NULL REFERENCES SELECT_FROM_UTN.BI_dim_aspecto_encuesta(aspecto_id),
    rango_cliente_id        INT NOT NULL REFERENCES SELECT_FROM_UTN.BI_dim_rango_etario_cliente(rango_cliente_id),
    rango_agente_id         INT NOT NULL REFERENCES SELECT_FROM_UTN.BI_dim_rango_etario_agente(rango_agente_id),

    cantidad_encuestas      INT NOT NULL,
    puntaje_total        INT NOT NULL,

    PRIMARY KEY (
        tiempo_id,
        aspecto_id,
        rango_cliente_id,
        rango_agente_id
    )
)
GO
CREATE TABLE SELECT_FROM_UTN.BI_hechos_propuesta (
    tiempo_solicitud_id      INT NOT NULL,
    tiempo_inicio_id         INT NOT NULL,
    temporada_id             INT NOT NULL,
    estado_id                INT NOT NULL,
    rango_cliente_id         INT NOT NULL,
    rango_agente_id          INT NOT NULL,

    cantidad_propuestas      INT NOT NULL,
    importe_total            DECIMAL(18,2) NOT NULL,
    dias_respuesta_total     INT NOT NULL,
    desvio_presupuesto_total DECIMAL(18,2) NOT NULL,

    PRIMARY KEY (
        tiempo_solicitud_id,
        tiempo_inicio_id,
        temporada_id,
        estado_id,
        rango_cliente_id,
        rango_agente_id
    )
)
GO



-- MIGRACION TABLAS DIMENSIONALES

CREATE PROCEDURE SELECT_FROM_UTN.BI_migrar_dim_tiempo
AS
BEGIN
    DECLARE @fecha DATE
    DECLARE @anio  INT
    DECLARE @mes   INT

    DECLARE cur_fechas CURSOR FOR
        SELECT Venta_Fecha_Venta         FROM SELECT_FROM_UTN.Venta     WHERE Venta_Fecha_Venta         IS NOT NULL
        UNION
        SELECT Solicitud_Fecha_Solicitud FROM SELECT_FROM_UTN.Solicitud WHERE Solicitud_Fecha_Solicitud IS NOT NULL
        UNION
        SELECT Propuesta_Fecha_Emision   FROM SELECT_FROM_UTN.Propuesta WHERE Propuesta_Fecha_Emision   IS NOT NULL
        UNION
        SELECT Propuesta_Fecha_Desde     FROM SELECT_FROM_UTN.Propuesta WHERE Propuesta_Fecha_Desde     IS NOT NULL
        UNION
        SELECT Encuesta_Fecha_Encuesta   FROM SELECT_FROM_UTN.Encuesta  WHERE Encuesta_Fecha_Encuesta   IS NOT NULL

    OPEN cur_fechas
    FETCH cur_fechas INTO @fecha

    WHILE (@@FETCH_STATUS = 0)
    BEGIN
        SET @anio = YEAR(@fecha)
        SET @mes  = MONTH(@fecha)

        IF NOT EXISTS (SELECT 1 FROM SELECT_FROM_UTN.BI_dim_tiempo WHERE tiempo_anio = @anio AND tiempo_mes = @mes)
            INSERT INTO SELECT_FROM_UTN.BI_dim_tiempo (tiempo_anio, tiempo_mes, tiempo_cuatrimestre)
            VALUES (@anio, @mes, SELECT_FROM_UTN.BI_getCuatrimestre(@mes))

        FETCH cur_fechas INTO @fecha
    END

    CLOSE cur_fechas
    DEALLOCATE cur_fechas
END
GO

CREATE PROCEDURE SELECT_FROM_UTN.BI_migrar_dim_temporada
AS
BEGIN
    INSERT INTO SELECT_FROM_UTN.BI_dim_temporada (temporada_nombre, temporada_mes_inicio, temporada_mes_fin)
    VALUES
        ('Verano',    1,  3),
        ('Otoño',     4,  6),
        ('Invierno',  7,  9),
        ('Primavera', 10, 12)
END
GO


CREATE PROCEDURE SELECT_FROM_UTN.BI_migrar_dim_rango_etario_cliente
AS
BEGIN
    INSERT INTO SELECT_FROM_UTN.BI_dim_rango_etario_cliente (rango_cliente_nombre, rango_cliente_edad_min, rango_cliente_edad_max)
    VALUES
        ('Menores de 25 años',  0,   25),
        ('Entre 25 y 35 años',  26,  35),
        ('Entre 35 y 50 años',  36,  50),
        ('Mayores de 50 años',  51,  999)
END
GO


CREATE PROCEDURE SELECT_FROM_UTN.BI_migrar_dim_rango_etario_agente
AS
BEGIN
    INSERT INTO SELECT_FROM_UTN.BI_dim_rango_etario_agente (rango_agente_nombre, rango_agente_edad_min, rango_agente_edad_max)
    VALUES
        ('Menor de 25 años',   0,   24),
        ('Entre 25 y 35 años', 25,  35),
        ('Entre 35 y 50 años', 36,  50),
        ('Mayores de 50 años', 51,  999)
END
GO


CREATE PROCEDURE SELECT_FROM_UTN.BI_migrar_dim_canal_venta
AS
BEGIN
    INSERT INTO SELECT_FROM_UTN.BI_dim_canal_venta (canal_nombre)
    SELECT Canal_Venta
    FROM   SELECT_FROM_UTN.Canal_Venta
END
GO


CREATE PROCEDURE SELECT_FROM_UTN.BI_migrar_dim_tipo_servicio
AS
BEGIN
    INSERT INTO SELECT_FROM_UTN.BI_dim_tipo_servicio (tipo_servicio_nombre)
    VALUES
        ('Venta Directa'),
        ('Propuesta a Medida')
END
GO


CREATE PROCEDURE SELECT_FROM_UTN.BI_migrar_dim_estado_propuesta
AS
BEGIN
    INSERT INTO SELECT_FROM_UTN.BI_dim_estado_propuesta (estado_nombre)
    SELECT Propuesta_Estado
    FROM   SELECT_FROM_UTN.Estado_Propuesta
END
GO


CREATE PROCEDURE SELECT_FROM_UTN.BI_migrar_dim_aspecto_encuesta
AS
BEGIN
    INSERT INTO SELECT_FROM_UTN.BI_dim_aspecto_encuesta (aspecto_nombre)
    SELECT Aspecto_Aspecto
    FROM   SELECT_FROM_UTN.Aspecto
END
GO



--MIGRACION TABLAS DE HECHOS

CREATE PROCEDURE SELECT_FROM_UTN.BI_migrar_hechos_venta_propuesta
AS
BEGIN
    INSERT INTO SELECT_FROM_UTN.BI_hechos_venta
    (
        tiempo_id,
        temporada_id,
        canal_id,
        tipo_servicio_id,
        rango_cliente_id,
        rango_agente_id,
        cantidad_ventas,
        importe_total
    )
    SELECT
        T.tiempo_id,
        TE.temporada_id,
        BC.canal_id,
        TS.tipo_servicio_id,
        RC.rango_cliente_id,
        RA.rango_agente_id,
        COUNT(*) AS cantidad_ventas,
        SUM(V.Venta_Importe_Total) AS importe_total
    FROM SELECT_FROM_UTN.Venta V
    JOIN SELECT_FROM_UTN.BI_dim_tiempo T
        ON T.tiempo_anio = YEAR(V.Venta_Fecha_Venta)
       AND T.tiempo_mes = MONTH(V.Venta_Fecha_Venta)
    JOIN SELECT_FROM_UTN.BI_dim_temporada TE
        ON MONTH(V.Venta_Fecha_Venta)
           BETWEEN TE.temporada_mes_inicio AND TE.temporada_mes_fin
    JOIN SELECT_FROM_UTN.Canal_Venta CV
        ON CV.Canal_ID = V.Canal_ID
    JOIN SELECT_FROM_UTN.BI_dim_canal_venta BC
        ON BC.canal_nombre = CV.Canal_Venta
    JOIN SELECT_FROM_UTN.BI_dim_tipo_servicio TS
        ON TS.tipo_servicio_nombre = 'Propuesta a Medida'
    JOIN SELECT_FROM_UTN.Cliente C
        ON C.Cliente_ID = V.Cliente_ID
    JOIN SELECT_FROM_UTN.BI_dim_rango_etario_cliente RC
        ON (YEAR(V.Venta_Fecha_Venta) - YEAR(C.Cliente_Fecha_Nac))
        BETWEEN RC.rango_cliente_edad_min AND RC.rango_cliente_edad_max
    JOIN SELECT_FROM_UTN.Agente A
        ON A.Agente_Legajo = V.Agente_Legajo
    JOIN SELECT_FROM_UTN.BI_dim_rango_etario_agente RA
        ON (YEAR(V.Venta_Fecha_Venta) - YEAR(A.Agente_Fecha_Nac))
        BETWEEN RA.rango_agente_edad_min AND RA.rango_agente_edad_max
    WHERE V.Venta_Fecha_Venta IS NOT NULL
      AND C.Cliente_Fecha_Nac IS NOT NULL
      AND A.Agente_Fecha_Nac IS NOT NULL
      AND V.Propuesta_Nro_Propuesta IS NOT NULL
    GROUP BY
        T.tiempo_id,
        TE.temporada_id,
        BC.canal_id,
        TS.tipo_servicio_id,
        RC.rango_cliente_id,
        RA.rango_agente_id
END
GO

CREATE PROCEDURE SELECT_FROM_UTN.BI_migrar_hechos_venta_directa
AS
BEGIN
    INSERT INTO SELECT_FROM_UTN.BI_hechos_venta
    (
        tiempo_id,
        temporada_id,
        canal_id,
        tipo_servicio_id,
        rango_cliente_id,
        rango_agente_id,
        cantidad_ventas,
        importe_total
    )
    SELECT
        T.tiempo_id,
        TE.temporada_id,
        BC.canal_id,
        TS.tipo_servicio_id,
        RC.rango_cliente_id,
        RA.rango_agente_id,
        COUNT(*) AS cantidad_ventas,
        SUM(V.Venta_Importe_Total) AS importe_total
    FROM SELECT_FROM_UTN.Venta V
    JOIN SELECT_FROM_UTN.BI_dim_tiempo T
        ON T.tiempo_anio = YEAR(V.Venta_Fecha_Venta)
       AND T.tiempo_mes = MONTH(V.Venta_Fecha_Venta)
    JOIN SELECT_FROM_UTN.BI_dim_temporada TE
        ON MONTH(V.Venta_Fecha_Venta)
           BETWEEN TE.temporada_mes_inicio AND TE.temporada_mes_fin
    JOIN SELECT_FROM_UTN.Canal_Venta CV
        ON CV.Canal_ID = V.Canal_ID
    JOIN SELECT_FROM_UTN.BI_dim_canal_venta BC
        ON BC.canal_nombre = CV.Canal_Venta
    JOIN SELECT_FROM_UTN.BI_dim_tipo_servicio TS
        ON TS.tipo_servicio_nombre = 'Venta Directa'
    JOIN SELECT_FROM_UTN.Cliente C
        ON C.Cliente_ID = V.Cliente_ID
    JOIN SELECT_FROM_UTN.BI_dim_rango_etario_cliente RC
        ON (YEAR(V.Venta_Fecha_Venta) - YEAR(C.Cliente_Fecha_Nac))
        BETWEEN RC.rango_cliente_edad_min AND RC.rango_cliente_edad_max
    JOIN SELECT_FROM_UTN.Agente A
        ON A.Agente_Legajo = V.Agente_Legajo
    JOIN SELECT_FROM_UTN.BI_dim_rango_etario_agente RA
        ON (YEAR(V.Venta_Fecha_Venta) - YEAR(A.Agente_Fecha_Nac))
        BETWEEN RA.rango_agente_edad_min AND RA.rango_agente_edad_max
    WHERE V.Venta_Fecha_Venta IS NOT NULL
      AND C.Cliente_Fecha_Nac IS NOT NULL
      AND A.Agente_Fecha_Nac IS NOT NULL
      AND V.Propuesta_Nro_Propuesta IS NULL
    GROUP BY
        T.tiempo_id,
        TE.temporada_id,
        BC.canal_id,
        TS.tipo_servicio_id,
        RC.rango_cliente_id,
        RA.rango_agente_id
END
GO

CREATE PROCEDURE SELECT_FROM_UTN.BI_migrar_hechos_solicitud
AS
BEGIN
    INSERT INTO SELECT_FROM_UTN.BI_hechos_solicitud
    (
        tiempo_id,
        temporada_id,
        rango_cliente_id,
        rango_agente_id,
        cantidad_solicitudes,
        dias_anticipacion_total,
        presupuesto_total
    )
    SELECT
        T.tiempo_id,
        TE.temporada_id,
        RC.rango_cliente_id,
        RA.rango_agente_id,

        COUNT(*) AS cantidad_solicitudes,

        SUM(
            DATEDIFF(
                DAY,
                S.Solicitud_Fecha_Solicitud,
                S.Solicitud_Fecha_Inicio_Tentativa
            )
        ) AS dias_anticipacion_total,

        SUM(S.Solicitud_Presupuesto_Estimado) AS presupuesto_total

    FROM SELECT_FROM_UTN.Solicitud S

    JOIN SELECT_FROM_UTN.BI_dim_tiempo T
        ON T.tiempo_anio = YEAR(S.Solicitud_Fecha_Solicitud)
       AND T.tiempo_mes = MONTH(S.Solicitud_Fecha_Solicitud)

    JOIN SELECT_FROM_UTN.BI_dim_temporada TE
        ON MONTH(S.Solicitud_Fecha_Solicitud)
        BETWEEN TE.temporada_mes_inicio
            AND TE.temporada_mes_fin

    JOIN SELECT_FROM_UTN.Cliente C
        ON C.Cliente_ID = S.Cliente_ID

    JOIN SELECT_FROM_UTN.BI_dim_rango_etario_cliente RC
        ON (YEAR(S.Solicitud_Fecha_Solicitud) - YEAR(C.Cliente_Fecha_Nac))
        BETWEEN RC.rango_cliente_edad_min
            AND RC.rango_cliente_edad_max

    JOIN SELECT_FROM_UTN.Agente A
        ON A.Agente_Legajo = S.Agente_Legajo

    JOIN SELECT_FROM_UTN.BI_dim_rango_etario_agente RA
        ON (YEAR(S.Solicitud_Fecha_Solicitud) - YEAR(A.Agente_Fecha_Nac))
        BETWEEN RA.rango_agente_edad_min
            AND RA.rango_agente_edad_max

    WHERE S.Solicitud_Fecha_Solicitud IS NOT NULL
      AND S.Solicitud_Fecha_Inicio_Tentativa IS NOT NULL
      AND S.Solicitud_Presupuesto_Estimado IS NOT NULL
      AND C.Cliente_Fecha_Nac IS NOT NULL
      AND A.Agente_Fecha_Nac IS NOT NULL

    GROUP BY
        T.tiempo_id,
        TE.temporada_id,
        RC.rango_cliente_id,
        RA.rango_agente_id
END
GO

CREATE PROCEDURE SELECT_FROM_UTN.BI_migrar_hechos_propuesta
AS
BEGIN
    INSERT INTO SELECT_FROM_UTN.BI_hechos_propuesta
    (
        tiempo_solicitud_id,
        tiempo_inicio_id,
        temporada_id,
        estado_id,
        rango_cliente_id,
        rango_agente_id,
        cantidad_propuestas,
        importe_total,
        dias_respuesta_total,
        desvio_presupuesto_total
    )
    SELECT
        TS.tiempo_id,
        TI.tiempo_id,
        TE.temporada_id,
        EP.estado_id,
        RC.rango_cliente_id,
        RA.rango_agente_id,

        COUNT(*) AS cantidad_propuestas,

        SUM(P.Propuesta_Importe_Total) AS importe_total,

        SUM(DATEDIFF(
            DAY,
            S.Solicitud_Fecha_Solicitud,
            P.Propuesta_Fecha_Emision
        )) AS dias_respuesta_total,

        SUM(
            P.Propuesta_Importe_Total -
            S.Solicitud_Presupuesto_Estimado
        ) AS desvio_presupuesto_total

    FROM SELECT_FROM_UTN.Propuesta P

    JOIN SELECT_FROM_UTN.Solicitud S
        ON S.Solicitud_Nro_Solicitud = P.Solicitud_Nro_Solicitud

    JOIN SELECT_FROM_UTN.BI_dim_tiempo TS
        ON TS.tiempo_anio = YEAR(S.Solicitud_Fecha_Solicitud)
       AND TS.tiempo_mes = MONTH(S.Solicitud_Fecha_Solicitud)

    JOIN SELECT_FROM_UTN.BI_dim_tiempo TI
        ON TI.tiempo_anio = YEAR(S.Solicitud_Fecha_Inicio_Tentativa)
       AND TI.tiempo_mes = MONTH(S.Solicitud_Fecha_Inicio_Tentativa)

    JOIN SELECT_FROM_UTN.BI_dim_temporada TE
        ON MONTH(S.Solicitud_Fecha_Inicio_Tentativa)
        BETWEEN TE.temporada_mes_inicio
            AND TE.temporada_mes_fin

    JOIN SELECT_FROM_UTN.Estado_Propuesta E
        ON E.Estado_ID = P.Estado_ID

    JOIN SELECT_FROM_UTN.BI_dim_estado_propuesta EP
        ON EP.estado_nombre = E.Propuesta_Estado

    JOIN SELECT_FROM_UTN.Cliente C
        ON C.Cliente_ID = S.Cliente_ID

    JOIN SELECT_FROM_UTN.BI_dim_rango_etario_cliente RC
        ON (YEAR(S.Solicitud_Fecha_Solicitud) - YEAR(C.Cliente_Fecha_Nac))
        BETWEEN RC.rango_cliente_edad_min
            AND RC.rango_cliente_edad_max

    JOIN SELECT_FROM_UTN.Agente A
        ON A.Agente_Legajo = S.Agente_Legajo

    JOIN SELECT_FROM_UTN.BI_dim_rango_etario_agente RA
        ON (YEAR(S.Solicitud_Fecha_Solicitud) - YEAR(A.Agente_Fecha_Nac))
        BETWEEN RA.rango_agente_edad_min
            AND RA.rango_agente_edad_max

    WHERE P.Propuesta_Fecha_Emision IS NOT NULL
      AND S.Solicitud_Fecha_Solicitud IS NOT NULL
      AND S.Solicitud_Fecha_Inicio_Tentativa IS NOT NULL
      AND P.Propuesta_Importe_Total IS NOT NULL
      AND S.Solicitud_Presupuesto_Estimado IS NOT NULL
      AND C.Cliente_Fecha_Nac IS NOT NULL
      AND A.Agente_Fecha_Nac IS NOT NULL

    GROUP BY
        TS.tiempo_id,
        TI.tiempo_id,
        TE.temporada_id,
        EP.estado_id,
        RC.rango_cliente_id,
        RA.rango_agente_id
END
GO

CREATE PROCEDURE SELECT_FROM_UTN.BI_migrar_hechos_encuesta
AS
BEGIN
    INSERT INTO SELECT_FROM_UTN.BI_hechos_encuesta
    (
        tiempo_id,
        aspecto_id,
        rango_agente_id,
        rango_cliente_id,
        cantidad_encuestas,
        puntaje_total
    )
    SELECT
        T.tiempo_id,
        BA.aspecto_id,
        RA.rango_agente_id,
        RC.rango_cliente_id,
        COUNT(*) AS cantidad_encuestas,
        SUM(DE.Detalle_Encuesta_Puntaje) AS puntaje_total

    FROM SELECT_FROM_UTN.Encuesta E

    JOIN SELECT_FROM_UTN.Detalle_Encuesta DE
        ON DE.Encuesta_Codigo_Encuesta = E.Encuesta_Codigo_Encuesta

    JOIN SELECT_FROM_UTN.Aspecto AP
        ON AP.Aspecto_ID = DE.Aspecto_ID

    JOIN SELECT_FROM_UTN.BI_dim_aspecto_encuesta BA
        ON BA.aspecto_nombre = AP.Aspecto_Aspecto

    JOIN SELECT_FROM_UTN.BI_dim_tiempo T
        ON T.tiempo_anio = YEAR(E.Encuesta_Fecha_Encuesta)
       AND T.tiempo_mes  = MONTH(E.Encuesta_Fecha_Encuesta)

    JOIN SELECT_FROM_UTN.Agente A
        ON A.Agente_Legajo = E.Agente_Legajo

    JOIN SELECT_FROM_UTN.BI_dim_rango_etario_agente RA
        ON (YEAR(E.Encuesta_Fecha_Encuesta) - YEAR(A.Agente_Fecha_Nac))
        BETWEEN RA.rango_agente_edad_min
            AND RA.rango_agente_edad_max

    JOIN SELECT_FROM_UTN.Cliente C
        ON C.Cliente_ID = E.Cliente_ID

    JOIN SELECT_FROM_UTN.BI_dim_rango_etario_cliente RC
        ON (YEAR(E.Encuesta_Fecha_Encuesta) - YEAR(C.Cliente_Fecha_Nac))
        BETWEEN RC.rango_cliente_edad_min
            AND RC.rango_cliente_edad_max

    WHERE E.Encuesta_Fecha_Encuesta IS NOT NULL
      AND A.Agente_Fecha_Nac IS NOT NULL
      AND C.Cliente_Fecha_Nac IS NOT NULL

    GROUP BY
        T.tiempo_id,
        BA.aspecto_id,
        RA.rango_agente_id,
        RC.rango_cliente_id
END
GO

-- CREACION DE VISTAS 

-- VISTA 1

CREATE VIEW SELECT_FROM_UTN.BI_VW_Ticket_Promedio AS
SELECT
    T.tiempo_anio                  AS Anio,
    T.tiempo_mes                   AS Mes,
    RC.rango_cliente_nombre        AS Rango_Etario_Cliente,
    BC.canal_nombre                AS Canal_Venta,
    SUM(FV.importe_total) * 1.0 / SUM(FV.cantidad_ventas) AS Ticket_Promedio,
    SUM(FV.cantidad_ventas)        AS Cantidad_Ventas
FROM SELECT_FROM_UTN.BI_hechos_venta FV
JOIN SELECT_FROM_UTN.BI_dim_tiempo T                ON T.tiempo_id          = FV.tiempo_id
JOIN SELECT_FROM_UTN.BI_dim_rango_etario_cliente RC ON RC.rango_cliente_id  = FV.rango_cliente_id
JOIN SELECT_FROM_UTN.BI_dim_canal_venta BC          ON BC.canal_id          = FV.canal_id
GROUP BY T.tiempo_anio, T.tiempo_mes, RC.rango_cliente_nombre, BC.canal_nombre
GO


-- VISTA 2

CREATE VIEW SELECT_FROM_UTN.BI_VW_Distribucion_Facturacion AS
WITH Totales AS (
    SELECT T.tiempo_anio, T.tiempo_cuatrimestre, SUM(FV.importe_total) AS total
    FROM SELECT_FROM_UTN.BI_hechos_venta FV
    JOIN SELECT_FROM_UTN.BI_dim_tiempo T ON T.tiempo_id = FV.tiempo_id
    GROUP BY T.tiempo_anio, T.tiempo_cuatrimestre
),
PorTipo AS (
    SELECT T.tiempo_anio, T.tiempo_cuatrimestre, TS.tipo_servicio_nombre, SUM(FV.importe_total) AS subtotal
    FROM SELECT_FROM_UTN.BI_hechos_venta FV
    JOIN SELECT_FROM_UTN.BI_dim_tiempo T         ON T.tiempo_id         = FV.tiempo_id
    JOIN SELECT_FROM_UTN.BI_dim_tipo_servicio TS ON TS.tipo_servicio_id = FV.tipo_servicio_id
    GROUP BY TS.tipo_servicio_nombre, T.tiempo_anio, T.tiempo_cuatrimestre 
)
SELECT
    P.tiempo_anio                                                                                  AS Anio,
    P.tiempo_cuatrimestre                                                                          AS Cuatrimestre,
    P.tipo_servicio_nombre                                                                         AS Tipo_Servicio,
    P.subtotal                                                                                     AS Facturacion,
    TL.total                                                                                       AS Total_Cuatrimestre,
    CAST(ROUND((P.subtotal * 100.0) / NULLIF(TL.total, 0), 3) AS DECIMAL(8,2))                   AS Porcentaje
FROM PorTipo P
JOIN Totales TL ON TL.tiempo_anio = P.tiempo_anio AND TL.tiempo_cuatrimestre = P.tiempo_cuatrimestre
GO


-- VISTA 3

CREATE VIEW SELECT_FROM_UTN.BI_VW_Ranking_Solicitudes_Temporada AS
WITH Solicitudes AS (
    SELECT
        T.tiempo_anio           AS Anio,
        TE.temporada_nombre     AS Temporada,
        RC.rango_cliente_nombre AS Rango_Etario_Cliente,
        SUM(FS.cantidad_solicitudes) AS Cantidad_Solicitudes
    FROM SELECT_FROM_UTN.BI_hechos_solicitud FS
    JOIN SELECT_FROM_UTN.BI_dim_tiempo T
        ON T.tiempo_id = FS.tiempo_id
    JOIN SELECT_FROM_UTN.BI_dim_temporada TE
        ON TE.temporada_id = FS.temporada_id
    JOIN SELECT_FROM_UTN.BI_dim_rango_etario_cliente RC
        ON RC.rango_cliente_id = FS.rango_cliente_id
    GROUP BY
        T.tiempo_anio,
        TE.temporada_nombre,
        RC.rango_cliente_nombre
)
SELECT *,
       DENSE_RANK() OVER (
           PARTITION BY Anio, Temporada
           ORDER BY Cantidad_Solicitudes DESC
       ) AS Ranking
FROM Solicitudes
GO

-- VISTA 4

CREATE VIEW SELECT_FROM_UTN.BI_VW_Anticipacion_Promedio_Solicitudes AS
SELECT
    T.tiempo_anio                                          AS Anio,
    T.tiempo_cuatrimestre                                  AS Cuatrimestre,
    RC.rango_cliente_nombre                               AS Rango_Etario_Cliente,
    SUM(FS.dias_anticipacion_total) * 1.0 / SUM(FS.cantidad_solicitudes) AS Anticipacion_Promedio_Dias,
    SUM(FS.cantidad_solicitudes) AS Cantidad_Solicitudes
FROM SELECT_FROM_UTN.BI_hechos_solicitud FS
JOIN SELECT_FROM_UTN.BI_dim_tiempo T                ON T.tiempo_id         = FS.tiempo_id
JOIN SELECT_FROM_UTN.BI_dim_rango_etario_cliente RC ON RC.rango_cliente_id = FS.rango_cliente_id
GROUP BY  RC.rango_cliente_nombre, T.tiempo_anio, T.tiempo_cuatrimestre
GO


-- VISTA 5

CREATE VIEW SELECT_FROM_UTN.BI_VW_Tasa_Aceptacion_Propuestas AS
WITH Total AS (
    SELECT T.tiempo_anio, T.tiempo_cuatrimestre, SUM(FP.cantidad_propuestas) AS total
    FROM SELECT_FROM_UTN.BI_hechos_propuesta FP
    JOIN SELECT_FROM_UTN.BI_dim_tiempo T ON T.tiempo_id = FP.tiempo_solicitud_id
    GROUP BY T.tiempo_anio, T.tiempo_cuatrimestre
),
Aceptadas AS (
    SELECT T.tiempo_anio, T.tiempo_cuatrimestre,  SUM(FP.cantidad_propuestas) AS aceptadas
    FROM SELECT_FROM_UTN.BI_hechos_propuesta FP
    JOIN SELECT_FROM_UTN.BI_dim_tiempo T              ON T.tiempo_id  = FP.tiempo_solicitud_id
    JOIN SELECT_FROM_UTN.BI_dim_estado_propuesta EP   ON EP.estado_id = FP.estado_id
    WHERE EP.estado_nombre = 'Aceptada'
    GROUP BY T.tiempo_anio, T.tiempo_cuatrimestre
)
SELECT
    TOT.tiempo_anio                                                                                      AS Anio,
    TOT.tiempo_cuatrimestre                                                                              AS Cuatrimestre,
    TOT.total                                                                                            AS Total_Propuestas,
    COALESCE(AC.aceptadas, 0)                                                                            AS Propuestas_Aceptadas,
    CAST(ROUND(COALESCE(AC.aceptadas, 0) * 100.0 / NULLIF(TOT.total, 0), 3) AS DECIMAL(8,2))            AS Tasa_Aceptacion_Porcentaje
FROM Total TOT
LEFT JOIN Aceptadas AC ON AC.tiempo_anio = TOT.tiempo_anio AND AC.tiempo_cuatrimestre = TOT.tiempo_cuatrimestre
GO


-- VISTA 6
CREATE VIEW SELECT_FROM_UTN.BI_VW_Cotizacion_Promedio_Temporada AS
SELECT
    TV.tiempo_anio      AS Anio,
    TE.temporada_nombre AS Temporada,
    SUM(FP.importe_total) * 1.0 / SUM(FP.cantidad_propuestas) AS Cotizacion_Promedio,
    SUM(FP.cantidad_propuestas) AS Cantidad_Propuestas

FROM SELECT_FROM_UTN.BI_hechos_propuesta FP
JOIN SELECT_FROM_UTN.BI_dim_tiempo TV
    ON TV.tiempo_id = FP.tiempo_inicio_id
JOIN SELECT_FROM_UTN.BI_dim_temporada TE
    ON TE.temporada_id = FP.temporada_id
GROUP BY
    TV.tiempo_anio,
    TE.temporada_nombre
GO


-- VISTA 7
CREATE VIEW SELECT_FROM_UTN.BI_VW_Tiempo_Promedio_Respuesta AS
SELECT
    T.tiempo_anio AS Anio,
    T.tiempo_mes AS Mes,
    RA.rango_agente_nombre AS Rango_Etario_Agente,
    SUM(FP.dias_respuesta_total) * 1.0 / SUM(FP.cantidad_propuestas) AS Tiempo_Promedio_Dias,
    SUM(FP.cantidad_propuestas) AS Cantidad_Propuestas

FROM SELECT_FROM_UTN.BI_hechos_propuesta FP

JOIN SELECT_FROM_UTN.BI_dim_tiempo T
    ON T.tiempo_id = FP.tiempo_solicitud_id

JOIN SELECT_FROM_UTN.BI_dim_rango_etario_agente RA
    ON RA.rango_agente_id = FP.rango_agente_id

GROUP BY
    T.tiempo_anio,
    T.tiempo_mes,
    RA.rango_agente_nombre
GO

-- VISTA 8
CREATE VIEW SELECT_FROM_UTN.BI_VW_Desvio_Presupuesto AS
SELECT
    SUM(PH.desvio_presupuesto_total) * 1.0 /
    SUM(PH.cantidad_propuestas) AS Desvio_Promedio
FROM SELECT_FROM_UTN.BI_hechos_propuesta PH
WHERE PH.cantidad_propuestas > 0
GO

 -- VISTA 9

CREATE VIEW SELECT_FROM_UTN.BI_VW_Ranking_Aspectos AS
WITH Aspectos AS (
    SELECT
        A.aspecto_nombre AS Aspecto,
        T.tiempo_cuatrimestre AS Cuatrimestre,
        T.tiempo_anio AS Anio,
        SUM(EH.puntaje_total) * 1.0 /
        SUM(EH.cantidad_encuestas) AS Promedio_Puntaje
    FROM SELECT_FROM_UTN.BI_hechos_encuesta EH
    JOIN SELECT_FROM_UTN.BI_dim_aspecto_encuesta A
        ON EH.aspecto_id = A.aspecto_id
    JOIN SELECT_FROM_UTN.BI_dim_tiempo T
        ON T.tiempo_id = EH.tiempo_id
    GROUP BY
        A.aspecto_nombre,
        T.tiempo_anio,
        T.tiempo_cuatrimestre
)
SELECT *,
       DENSE_RANK() OVER (
           PARTITION BY Cuatrimestre
           ORDER BY Promedio_Puntaje DESC
       ) AS Ranking_Mejor,
       DENSE_RANK() OVER (
           PARTITION BY Cuatrimestre
           ORDER BY Promedio_Puntaje ASC
       ) AS Ranking_Peor
FROM Aspectos
GO

 --VISTA 10
 CREATE VIEW SELECT_FROM_UTN.BI_VW_Satisfaccion_Promedio_Por_Agente AS
SELECT
    AE.rango_agente_nombre AS Rango,
    T.tiempo_mes AS Mes,
    T.tiempo_anio AS Anio,
    SUM(EH.puntaje_total) * 1.0 /
    SUM(EH.cantidad_encuestas) AS Promedio_Puntaje
FROM SELECT_FROM_UTN.BI_hechos_encuesta EH
JOIN SELECT_FROM_UTN.BI_dim_rango_etario_agente AE
    ON EH.rango_agente_id = AE.rango_agente_id
JOIN SELECT_FROM_UTN.BI_dim_tiempo T
    ON T.tiempo_id = EH.tiempo_id
GROUP BY
    AE.rango_agente_nombre,
    T.tiempo_anio,
    T.tiempo_mes
GO



--EXECUTE MIGRACION TABLAS DIMENSIONALES

EXEC SELECT_FROM_UTN.BI_migrar_dim_tiempo;
GO

EXEC SELECT_FROM_UTN.BI_migrar_dim_temporada;
GO

EXEC SELECT_FROM_UTN.BI_migrar_dim_rango_etario_cliente;
GO

EXEC SELECT_FROM_UTN.BI_migrar_dim_rango_etario_agente;
GO

EXEC SELECT_FROM_UTN.BI_migrar_dim_canal_venta;
GO

EXEC SELECT_FROM_UTN.BI_migrar_dim_tipo_servicio;
GO

EXEC SELECT_FROM_UTN.BI_migrar_dim_estado_propuesta;
GO

EXEC SELECT_FROM_UTN.BI_migrar_dim_aspecto_encuesta;
GO

--EXECUTE MIGRACION TABLAS DE HECHOS

EXEC SELECT_FROM_UTN.BI_migrar_hechos_venta_directa;
GO

EXEC SELECT_FROM_UTN.BI_migrar_hechos_venta_propuesta;
GO

EXEC SELECT_FROM_UTN.BI_migrar_hechos_solicitud;
GO

EXEC SELECT_FROM_UTN.BI_migrar_hechos_propuesta;
GO

EXEC SELECT_FROM_UTN.BI_migrar_hechos_encuesta;
GO

