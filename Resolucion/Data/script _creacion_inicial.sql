
USE [GD1C2026]
GO

CREATE SCHEMA SELECT_FROM_UTN
GO

-- CREACIONES DE TABLAS --

CREATE TABLE SELECT_FROM_UTN.Provincia(
    Provincia_ID INT IDENTITY(1,1) PRIMARY KEY,
    Provincia_Nombre NVARCHAR(255) NOT NULL UNIQUE
)
GO



CREATE TABLE SELECT_FROM_UTN.Pais(
    Pais_ID INT IDENTITY(1,1) PRIMARY KEY,
    Pais_Nombre NVARCHAR(255) NOT NULL UNIQUE
)
GO



CREATE TABLE SELECT_FROM_UTN.Localidad(
    Localidad_ID INT IDENTITY(1,1) PRIMARY KEY,
    Localidad_Nombre NVARCHAR(255) NOT NULL,
    Provincia_ID INT NOT NULL REFERENCES SELECT_FROM_UTN.Provincia(Provincia_ID)
)
GO



CREATE TABLE SELECT_FROM_UTN.Ciudad(
    Ciudad_ID INT IDENTITY(1,1) PRIMARY KEY,
    Ciudad_Nombre NVARCHAR(255) NOT NULL,
    Pais_ID INT NOT NULL REFERENCES SELECT_FROM_UTN.Pais(Pais_ID)
)
GO



CREATE TABLE SELECT_FROM_UTN.Canal_Venta(
    Canal_ID INT IDENTITY(1,1) PRIMARY KEY,
    Canal_Venta NVARCHAR(255) NOT NULL UNIQUE
)
GO


CREATE TABLE SELECT_FROM_UTN.Medio_Pago(
    Medio_Pago_ID INT IDENTITY(1,1) PRIMARY KEY,
    Valor_Medio_Pago NVARCHAR(255) NOT NULL UNIQUE

)
GO



CREATE TABLE SELECT_FROM_UTN.Estado_Propuesta(
    Estado_ID INT IDENTITY(1,1) PRIMARY KEY,
    Propuesta_Estado NVARCHAR(255) NOT NULL UNIQUE
)
GO



CREATE TABLE SELECT_FROM_UTN.Aspecto(
    Aspecto_ID INT IDENTITY(1,1) PRIMARY KEY,
    Aspecto_Aspecto NVARCHAR(255) NOT NULL UNIQUE

)
GO



CREATE TABLE SELECT_FROM_UTN.Agencia(
    Agencia_Nro_Agencia BIGINT PRIMARY KEY,
    Agencia_Direccion NVARCHAR(255),
    Agencia_Telefono NVARCHAR(255),
    Agencia_Mail NVARCHAR(255),
    Localidad_ID INT REFERENCES SELECT_FROM_UTN.Localidad(Localidad_ID),

        
)
GO



CREATE TABLE SELECT_FROM_UTN.Agente(
    Agente_Legajo BIGINT PRIMARY KEY,
    Agente_Nombre NVARCHAR(255),
    Agente_Apellido NVARCHAR(255),
    Agente_Dni NVARCHAR(255),
    Agente_Fecha_Nac DATE,
    Agente_Telefono NVARCHAR(255),
    Agente_Mail NVARCHAR(255),
    Agente_Direccion NVARCHAR(255),

    Localidad_ID INT REFERENCES SELECT_FROM_UTN.Localidad(Localidad_ID),
    Agencia_Nro_Agencia BIGINT REFERENCES SELECT_FROM_UTN.Agencia(Agencia_Nro_Agencia)

        
)
GO



CREATE TABLE SELECT_FROM_UTN.Cliente(
    Cliente_ID INT IDENTITY(1,1) PRIMARY KEY,

    Cliente_Nombre NVARCHAR(255),
    Cliente_Apellido NVARCHAR(255),
    Cliente_Dni NVARCHAR(255),
    Cliente_Tel NVARCHAR(255),
    Cliente_Mail NVARCHAR(255),
    Cliente_Direccion NVARCHAR(255),
    Cliente_Fecha_Nac DATE,

    Localidad_ID INT REFERENCES SELECT_FROM_UTN.Localidad(Localidad_ID)
        
)
GO



CREATE TABLE SELECT_FROM_UTN.Proveedor(
    Proveedor_ID INT IDENTITY(1,1) PRIMARY KEY,

    Proveedor_Nombre NVARCHAR(255),
    Proveedor_Mail NVARCHAR(255),
    Proveedor_Telefono NVARCHAR(255)
)
GO

CREATE TABLE SELECT_FROM_UTN.Alianza(
    Alianza_ID INT IDENTITY(1,1) PRIMARY KEY,

    Alianza_Nombre NVARCHAR(255)
   
)
GO


CREATE TABLE SELECT_FROM_UTN.Aerolinea(
    Aerolinea_Codigo NVARCHAR(255) PRIMARY KEY,

    Aerolinea_Nombre NVARCHAR(255),

    Alianza_ID INT REFERENCES SELECT_FROM_UTN.Alianza(Alianza_ID),

    Pais_ID INT  REFERENCES SELECT_FROM_UTN.Pais(Pais_ID)

        
)
GO



CREATE TABLE SELECT_FROM_UTN.Aeropuerto(
    Aeropuerto_Codigo NVARCHAR(10) PRIMARY KEY,

    Aeropuerto_Descripcion NVARCHAR(200),

    Ciudad_ID INT REFERENCES SELECT_FROM_UTN.Ciudad(Ciudad_ID),

        
)
GO



CREATE TABLE SELECT_FROM_UTN.Vuelo(
    Vuelo_ID INT IDENTITY(1,1) PRIMARY KEY,

    Vuelo_Fecha_Salida DATE,
    Vuelo_Horario_Salida NVARCHAR(50),

    Vuelo_Fecha_Llegada DATE,
    Vuelo_Horario_Llegada NVARCHAR(50),

    Vuelo_Duracion INT,
    Vuelo_Precio DECIMAL(18,2),

    Vuelo_Incluye_Valija BIT,
    Vuelo_Incluye_Carry BIT,

    Aeropuerto_Llegada_Codigo NVARCHAR(10) REFERENCES SELECT_FROM_UTN.Aeropuerto(Aeropuerto_Codigo),
    Aeropuerto_Salida_Codigo NVARCHAR(10) REFERENCES SELECT_FROM_UTN.Aeropuerto(Aeropuerto_Codigo),

    Aerolinea_Codigo NVARCHAR(255) REFERENCES SELECT_FROM_UTN.Aerolinea(Aerolinea_Codigo)

        
)
GO



CREATE TABLE SELECT_FROM_UTN.Hospedaje(
    Hospedaje_ID INT IDENTITY(1,1) PRIMARY KEY,

    Ciudad_ID INT REFERENCES SELECT_FROM_UTN.Ciudad(Ciudad_ID),

    Hospedaje_Direccion NVARCHAR(255),
    Hospedaje_Nombre NVARCHAR(255),

    Hospedaje_Incluye_Desayuno BIT,

    Hospedaje_Check_Out NVARCHAR(50),
    Hospedaje_Check_In NVARCHAR(50),
        
        
)
GO



CREATE TABLE SELECT_FROM_UTN.Habitacion(
    Habitacion_ID INT IDENTITY(1,1) PRIMARY KEY,

    Habitacion_Precio_Noche DECIMAL(18,2),
    Habitacion_Descripcion NVARCHAR(MAX),
    Habitacion_Nombre NVARCHAR(255),

    Hospedaje_ID INT REFERENCES SELECT_FROM_UTN.Hospedaje(Hospedaje_ID)

        
)
GO


CREATE TABLE SELECT_FROM_UTN.Excursion(
    Excursion_ID INT IDENTITY(1,1) PRIMARY KEY,

    Excursion_Nombre NVARCHAR(255),
    Excursion_Duracion INT,
    Excursion_Precio DECIMAL(18,2),
    Excursion_Descripcion NVARCHAR(MAX),
    Excursion_Horario NVARCHAR(50),

    Proveedor_ID INT REFERENCES SELECT_FROM_UTN.Proveedor(Proveedor_ID)
        
)
GO




CREATE TABLE SELECT_FROM_UTN.Solicitud(
    Solicitud_Nro_Solicitud BIGINT PRIMARY KEY,

    Solicitud_Fecha_Solicitud DATE,
    Solicitud_Fecha_Inicio_Tentativa DATE,
    Solicitud_Fecha_Fin_Tentativa DATE,

    Solicitud_Cant_Pax INT,

    Solicitud_Observaciones NVARCHAR(MAX),

    Solicitud_Presupuesto_Estimado DECIMAL(18,2),

    Cliente_ID INT REFERENCES SELECT_FROM_UTN.Cliente(Cliente_ID),
    Agente_Legajo BIGINT REFERENCES SELECT_FROM_UTN.Agente(Agente_Legajo)
        
)
GO



CREATE TABLE SELECT_FROM_UTN.Detalle_Solicitud(
    Detalle_Solicitud_ID INT IDENTITY(1,1) PRIMARY KEY,

    Detalle_Solicitud_Cant_Dias_Aprox INT,
    Detalle_Solicitud_Observaciones NVARCHAR(MAX),

    Solicitud_Nro_Solicitud BIGINT REFERENCES SELECT_FROM_UTN.Solicitud(Solicitud_Nro_Solicitud),
    Ciudad_ID INT REFERENCES SELECT_FROM_UTN.Ciudad(Ciudad_ID)


        
)
GO



CREATE TABLE SELECT_FROM_UTN.Propuesta(
    Propuesta_Nro_Propuesta BIGINT PRIMARY KEY,

    Propuesta_Fecha_Emision DATE,
    Propuesta_Vigencia_Hasta DATE,

    Propuesta_Fecha_Desde DATE,
    Propuesta_Fecha_Hasta DATE,

    Propuesta_Subtotal DECIMAL(18,2),
    Propuesta_Descuento DECIMAL(18,2),
    Propuesta_Importe_Total DECIMAL(18,2),

    Estado_ID INT REFERENCES SELECT_FROM_UTN.Estado_Propuesta(Estado_ID),

    Solicitud_Nro_Solicitud BIGINT REFERENCES SELECT_FROM_UTN.Solicitud(Solicitud_Nro_Solicitud),
    Agente_Legajo BIGINT REFERENCES SELECT_FROM_UTN.Agente(Agente_Legajo)

       
)
GO



CREATE TABLE SELECT_FROM_UTN.Venta(
    Venta_Nro_Venta BIGINT PRIMARY KEY,

    Venta_Fecha_Venta DATE,

    Venta_Subtotal DECIMAL(18,2),
    Venta_Descuento DECIMAL(18,2),
    Venta_Importe_Total DECIMAL(18,2),

    Cliente_ID INT REFERENCES SELECT_FROM_UTN.Cliente(Cliente_ID),
    Agente_Legajo BIGINT REFERENCES SELECT_FROM_UTN.Agente(Agente_Legajo),

    Canal_ID INT REFERENCES SELECT_FROM_UTN.Canal_Venta(Canal_ID),
    Medio_Pago_ID INT REFERENCES SELECT_FROM_UTN.Medio_Pago(Medio_Pago_ID),

    Propuesta_Nro_Propuesta BIGINT NULL REFERENCES SELECT_FROM_UTN.Propuesta(Propuesta_Nro_Propuesta)
     
)
GO



CREATE TABLE SELECT_FROM_UTN.Encuesta(
    Encuesta_Codigo_Encuesta BIGINT PRIMARY KEY,

    Encuesta_Fecha_Encuesta DATE,
    Encuesta_Comentarios NVARCHAR(MAX),

    Cliente_ID INT REFERENCES SELECT_FROM_UTN.Cliente(Cliente_ID),
    Agente_Legajo BIGINT REFERENCES SELECT_FROM_UTN.Agente(Agente_Legajo)
        
)
GO



CREATE TABLE SELECT_FROM_UTN.Detalle_Propuesta_Vuelo(
    Propuesta_Nro_Propuesta BIGINT REFERENCES SELECT_FROM_UTN.Propuesta(Propuesta_Nro_Propuesta),
    Vuelo_ID INT REFERENCES SELECT_FROM_UTN.Vuelo(Vuelo_ID),

    Detalle_Propuesta_Vuelo_Cant_Pasajes INT,
    Detalle_Propuesta_Vuelo_Precio DECIMAL(18,2),
    Detalle_Propuesta_Vuelo_Subtotal DECIMAL(18,2),

    Detalle_Propuesta_Vuelo_ID INT NOT NULL IDENTITY(1,1),
    
        PRIMARY KEY (
            Propuesta_Nro_Propuesta,
            Detalle_Propuesta_Vuelo_ID
        )
        
)
GO



CREATE TABLE SELECT_FROM_UTN.Detalle_Propuesta_Hospedaje(
    Propuesta_Nro_Propuesta BIGINT REFERENCES SELECT_FROM_UTN.Propuesta(Propuesta_Nro_Propuesta),
    Habitacion_ID INT REFERENCES SELECT_FROM_UTN.Habitacion(Habitacion_ID),

    Detalle_Propuesta_Hospedaje_Fecha_Desde DATE,
    Detalle_Propuesta_Hospedaje_Fecha_Hasta DATE,

    Detalle_Propuesta_Hospedaje_Cant INT,
    Detalle_Propuesta_Hospedaje_Precio DECIMAL(18,2),
    Detalle_Propuesta_Hospedaje_Subtotal DECIMAL(18,2),

    Detalle_Propuesta_Hospedaje_ID INT NOT NULL IDENTITY(1,1),
    
        PRIMARY KEY (
            Propuesta_Nro_Propuesta,
            Detalle_Propuesta_Hospedaje_ID
        ) 
)
GO



CREATE TABLE SELECT_FROM_UTN.Detalle_Venta_Vuelo(
    Venta_Nro_Venta BIGINT REFERENCES SELECT_FROM_UTN.Venta(Venta_Nro_Venta),
    Vuelo_ID INT REFERENCES SELECT_FROM_UTN.Vuelo(Vuelo_ID),

    Detalle_Venta_Vuelo_Cantidad_Pasajes INT,
    Detalle_Venta_Vuelo_Precio_Unitario DECIMAL(18,2),
    Detalle_Venta_Vuelo_Subtotal DECIMAL(18,2),
    Detalle_Venta_Vuelo_Cod_Reserva NVARCHAR(255),

    Detalle_Venta_Vuelo_ID INT NOT NULL IDENTITY(1,1),
    
        PRIMARY KEY (
            Venta_Nro_Venta,
            Detalle_Venta_Vuelo_ID
        )
        
)
GO



CREATE TABLE SELECT_FROM_UTN.Detalle_Venta_Hospedaje(
    Venta_Nro_Venta BIGINT REFERENCES SELECT_FROM_UTN.Venta(Venta_Nro_Venta),
    Habitacion_ID INT REFERENCES SELECT_FROM_UTN.Habitacion(Habitacion_ID),

    Detalle_Venta_Hospedaje_Fecha_Desde DATE,
    Detalle_Venta_Hospedaje_Fecha_Hasta DATE,

    Detalle_Venta_Hospedaje_Cantidad INT,
    Detalle_Venta_Hospedaje_Precio_Unitario DECIMAL(18,2),
    Detalle_Venta_Hospedaje_Subtotal DECIMAL(18,2),
    Detalle_Venta_Hospedaje_Cod_Reserva NVARCHAR(255),

    Detalle_Venta_Hospedaje_ID INT NOT NULL IDENTITY(1,1),
    
        PRIMARY KEY (
            Venta_Nro_Venta,
            Detalle_Venta_Hospedaje_ID
        )
        
)
GO


CREATE TABLE SELECT_FROM_UTN.Detalle_Venta_Excursion(
    Venta_Nro_Venta BIGINT REFERENCES SELECT_FROM_UTN.Venta(Venta_Nro_Venta),
    Excursion_ID INT REFERENCES SELECT_FROM_UTN.Excursion(Excursion_ID),

    Detalle_Venta_Excursion_Fecha_Reserva DATE,

    Detalle_Venta_Excursion_Cant INT,
    Detalle_Venta_Excursion_Precio_Unitario DECIMAL(18,2),
    Detalle_Venta_Excursion_Subtotal DECIMAL(18,2),
    Detalle_Venta_Excursion_Cod_Reserva NVARCHAR(255),

    Detalle_Venta_Excursion_ID INT NOT NULL IDENTITY(1,1),
    
        PRIMARY KEY (
            Venta_Nro_Venta,
            Detalle_Venta_Excursion_ID
        )
        
)
GO



CREATE TABLE SELECT_FROM_UTN.Detalle_Encuesta(
    Encuesta_Codigo_Encuesta BIGINT REFERENCES SELECT_FROM_UTN.Encuesta(Encuesta_Codigo_Encuesta),
    Aspecto_ID INT REFERENCES SELECT_FROM_UTN.Aspecto(Aspecto_ID),

    Detalle_Encuesta_Puntaje INT,

    CONSTRAINT PK_Detalle_Encuesta
        PRIMARY KEY (
            Encuesta_Codigo_Encuesta,
            Aspecto_ID
        )
)
GO
-- CREACION INDICES --


CREATE INDEX Index_Cliente_Dni ON SELECT_FROM_UTN.Cliente(Cliente_Dni)
GO

CREATE INDEX Index_Habitacion_Hospedaje ON SELECT_FROM_UTN.Habitacion(Hospedaje_ID)
GO

CREATE INDEX Index_Agente_Agencia ON SELECT_FROM_UTN.Agente(Agencia_Nro_Agencia)
GO

CREATE INDEX Index_Excursion_Proveedor ON SELECT_FROM_UTN.Excursion(Proveedor_ID) 
GO

CREATE INDEX Index_Propuesta_Solicitud ON SELECT_FROM_UTN.Propuesta(Solicitud_Nro_Solicitud)
GO

CREATE INDEX Index_Solicitud_Cliente ON SELECT_FROM_UTN.Solicitud(Cliente_ID)
GO

CREATE INDEX Index_Encuesta_Cliente ON SELECT_FROM_UTN.Encuesta(Cliente_ID)
GO

CREATE INDEX Index_Localidad_Provincia ON SELECT_FROM_UTN.Localidad(Provincia_ID)
GO

CREATE INDEX Index_Ciudad_Pais ON SELECT_FROM_UTN.Ciudad(Pais_ID)
GO





-- CREACION PROCEDIMIENTOS --

-- Independientes
CREATE OR ALTER PROCEDURE SELECT_FROM_UTN.Migracion_Pais
AS 
BEGIN
    -- Se realiza la migracion de todos los paises teniendo en cuenta su nombre
    -- Se obtienen de unificar los paises de aeropuertos, aerolinea y hospedaje
    INSERT INTO SELECT_FROM_UTN.Pais(Pais_Nombre)

    SELECT DISTINCT Aeropuerto_Salida_Pais FROM
    gd_esquema.Maestra WHERE Aeropuerto_Salida_Pais IS NOT NULL

    UNION
    SELECT DISTINCT Aeropuerto_Llegada_Pais FROM
    gd_esquema.Maestra WHERE Aeropuerto_Llegada_Pais IS NOT NULL

    UNION
    SELECT DISTINCT Aerolinea_Pais FROM
    gd_esquema.Maestra WHERE Aerolinea_Pais IS NOT NULL

    UNION
    SELECT DISTINCT Hospedaje_Pais FROM
    gd_esquema.Maestra WHERE Hospedaje_Pais IS NOT NULL

END
GO
CREATE OR ALTER PROCEDURE SELECT_FROM_UTN.Migracion_Provincia
AS
BEGIN
    -- Se migran las provincias desde Agencia, Agente y Cliente, unificando los datos 
     INSERT INTO SELECT_FROM_UTN.Provincia(Provincia_Nombre)

     SELECT DISTINCT Agencia_Provincia FROM
     gd_esquema.Maestra WHERE Agencia_Provincia IS NOT NULL

     UNION
     SELECT DISTINCT Agente_Provincia FROM
     gd_esquema.Maestra WHERE Agente_Provincia IS NOT NULL

     UNION
     SELECT DISTINCT Cliente_Provincia FROM
     gd_esquema.Maestra WHERE Cliente_Provincia IS NOT NULL
END 
GO

CREATE OR ALTER PROCEDURE SELECT_FROM_UTN.Migracion_Canal_Venta
AS
BEGIN
    -- Se migran los distintos canales de venta asociados a una venta
    INSERT INTO SELECT_FROM_UTN.Canal_Venta(Canal_Venta)

    SELECT DISTINCT Venta_Canal_Venta FROM
    gd_esquema.Maestra WHERE Venta_Canal_Venta IS NOT NULL

END
GO

CREATE PROCEDURE SELECT_FROM_UTN.Migracion_Medio_Pago
AS
BEGIN
    -- Se migran los distintos medios de pagos asociados a una venta
    INSERT INTO SELECT_FROM_UTN.Medio_Pago(Valor_Medio_Pago)

    SELECT DISTINCT Venta_Medio_Pago FROM
    gd_esquema.Maestra WHERE Venta_Medio_Pago IS NOT NULL

END
GO

CREATE OR ALTER PROCEDURE SELECT_FROM_UTN.Migracion_Estado
AS 
BEGIN
    -- Se migran los distintos estados que existen de la propuesta
    INSERT INTO SELECT_FROM_UTN.Estado_Propuesta(Propuesta_Estado)

    SELECT DISTINCT Propuesta_Estado FROM
    gd_esquema.Maestra WHERE Propuesta_Estado IS NOT NULL

END 
GO
CREATE OR ALTER PROCEDURE SELECT_FROM_UTN.Migracion_Aspecto
AS 
BEGIN
-- Se migran los distintos aspectos
INSERT INTO SELECT_FROM_UTN.Aspecto(Aspecto_Aspecto)
    
    SELECT DISTINCT Aspecto_Aspecto FROM
    gd_esquema.Maestra WHERE Aspecto_Aspecto IS NOT NULL

END
GO

CREATE OR ALTER PROCEDURE SELECT_FROM_UTN.Migracion_Alianza
AS
BEGIN
    -- Se migran las distintas alianzas existentes de los aeropuertos
    INSERT INTO SELECT_FROM_UTN.Alianza(Alianza_Nombre)

    SELECT DISTINCT Aerolinea_Alianza
    FROM gd_esquema.Maestra WHERE Aerolinea_Alianza IS NOT NULL

END
GO


CREATE OR ALTER PROCEDURE SELECT_FROM_UTN.Migracion_Proveedor
AS
BEGIN
    -- Se migran los distintos proveedores existentes
    INSERT INTO SELECT_FROM_UTN.Proveedor(
        Proveedor_Nombre,
        Proveedor_Mail,
        Proveedor_Telefono
    )

    SELECT DISTINCT
        Proveedor_Nombre,
        Proveedor_Mail,
        Proveedor_Telefono

    FROM gd_esquema.Maestra  WHERE Proveedor_Nombre IS NOT NULL

END
GO
  -- dependen Pais/ Provincia

CREATE OR ALTER PROCEDURE SELECT_FROM_UTN.Migrar_localidades
AS
BEGIN
    
    -- Se migra desde la tabla maestra todas las localidades unificandolas de agencia, cliente y agente
    -- se tiene en cuenta su ciudad ya que puede haber diferentes localidades con la misma ciudad
    INSERT INTO SELECT_FROM_UTN.Localidad(
        Localidad_Nombre,
        Provincia_ID
    )

    SELECT DISTINCT
        M.Agencia_Localidad,
        P.Provincia_ID
    FROM gd_esquema.Maestra M
    JOIN SELECT_FROM_UTN.Provincia P
        ON P.Provincia_Nombre = M.Agencia_Provincia
    WHERE M.Agencia_Localidad IS NOT NULL

    UNION

    SELECT DISTINCT
        M.Cliente_Localidad,
        P.Provincia_ID
    FROM gd_esquema.Maestra M
    JOIN SELECT_FROM_UTN.Provincia P
        ON P.Provincia_Nombre = M.Cliente_Provincia
    WHERE M.Cliente_Localidad IS NOT NULL

    UNION

    SELECT DISTINCT
        M.Agente_Localidad,
        P.Provincia_ID
    FROM gd_esquema.Maestra M
    JOIN SELECT_FROM_UTN.Provincia P
        ON P.Provincia_Nombre = M.Agente_Provincia
    WHERE M.Agente_Localidad IS NOT NULL
END
GO

CREATE OR ALTER PROCEDURE SELECT_FROM_UTN.Migrar_ciudades
AS
BEGIN
    INSERT INTO SELECT_FROM_UTN.Ciudad(
        Ciudad_Nombre,
        Pais_ID
    )
    -- Se migran las ciudades de los aeropuertos y hospedaje. 
    -- No se tiene en cuenta las ciudades de solicitud detalle ya que se verifico que estas ya son cubiertas por el hospedaje y aeropuertos
    SELECT DISTINCT
        M.Aeropuerto_Salida_Ciudad,
        P.Pais_ID
    FROM gd_esquema.Maestra M
    JOIN SELECT_FROM_UTN.Pais P
        ON P.Pais_Nombre = M.Aeropuerto_Salida_Pais
    WHERE M.Aeropuerto_Salida_Ciudad IS NOT NULL

    UNION

    SELECT DISTINCT
        M.Aeropuerto_Llegada_Ciudad,
        P.Pais_ID
    FROM gd_esquema.Maestra M
    JOIN SELECT_FROM_UTN.Pais P
        ON P.Pais_Nombre = M.Aeropuerto_Llegada_Pais
    WHERE M.Aeropuerto_Llegada_Ciudad IS NOT NULL

    UNION

    SELECT DISTINCT
        M.Hospedaje_Ciudad,
        P.Pais_ID
   FROM gd_esquema.Maestra M
    JOIN SELECT_FROM_UTN.Pais P
        ON P.Pais_Nombre = M.Hospedaje_Pais
    WHERE M.Hospedaje_Ciudad IS NOT NULL
   
END
GO


CREATE OR ALTER PROCEDURE SELECT_FROM_UTN.migrar_agencias
AS
BEGIN
    -- Se migran las distintas agencias existentes
    INSERT INTO SELECT_FROM_UTN.Agencia(
        Agencia_Nro_Agencia,
        Agencia_Direccion,
        Agencia_Telefono,
        Agencia_Mail,
        Localidad_ID
    )

    SELECT DISTINCT
        M.Agencia_Nro_Agencia,
        M.Agencia_Direccion,
        M.Agencia_Telefono,
        M.Agencia_Mail,
        L.Localidad_ID
        
    FROM gd_esquema.Maestra AS M
    -- Se realiza un doble join para que coincida el nombre de la localidad y su provincia correspondiente
    JOIN SELECT_FROM_UTN.Localidad AS L
        ON L.Localidad_Nombre = M.Agencia_Localidad

    JOIN SELECT_FROM_UTN.Provincia P
        ON P.Provincia_ID = L.Provincia_ID
       AND P.Provincia_Nombre = M.Agencia_Provincia

    WHERE M.Agencia_Nro_Agencia IS NOT NULL
END
GO


CREATE OR ALTER PROCEDURE SELECT_FROM_UTN.Migrar_Clientes
AS
BEGIN
    -- Se migran los distintos clientes existentes
    INSERT INTO SELECT_FROM_UTN.Cliente(
        Cliente_Nombre,
        Cliente_Apellido,
        Cliente_Dni,
        Cliente_Tel,
        Cliente_Mail,
        Cliente_Direccion,
        Cliente_Fecha_Nac,
        Localidad_ID
    )

    SELECT DISTINCT
        M.Cliente_Nombre,
        M.Cliente_Apellido,
        M.Cliente_Dni,
        M.Cliente_Tel,
        M.Cliente_Mail,
        M.Cliente_Direccion,
        M.Cliente_Fecha_Nac,
     L.Localidad_ID

    FROM gd_esquema.Maestra AS M
    -- Se realizan 2 joins para que coincida la localidad y la provincia
    JOIN SELECT_FROM_UTN.Localidad AS L
        ON L.Localidad_Nombre = M.Cliente_Localidad

    JOIN SELECT_FROM_UTN.Provincia AS P
        ON P.Provincia_ID = L.Provincia_ID
       AND P.Provincia_Nombre = M.Cliente_Provincia

    WHERE M.Cliente_Dni IS NOT NULL

END
GO

CREATE OR ALTER PROCEDURE SELECT_FROM_UTN.Migrar_Agentes
AS
BEGIN  
    --Se migran los distintos agentes existentes de cada agencia
    INSERT INTO SELECT_FROM_UTN.Agente(
        Agente_Legajo,
        Agente_Nombre,
        Agente_Apellido,
        Agente_Dni,
        Agente_Fecha_Nac,
        Agente_Telefono,
        Agente_Mail,
        Agente_Direccion,
        Localidad_ID,
        Agencia_Nro_Agencia
    )

    SELECT DISTINCT
        M.Agente_Legajo,
        M.Agente_Nombre,
        M.Agente_Apellido,
        M.Agente_Dni,
        M.Agente_Fecha_Nac,
        M.Agente_Telefono,
        M.Agente_Mail,
        M.Agente_Direccion,
        L.Localidad_ID,
        M.Agencia_Nro_Agencia

    FROM gd_esquema.Maestra AS M

    JOIN SELECT_FROM_UTN.Localidad AS L
        ON L.Localidad_Nombre = M.Agente_Localidad

    JOIN SELECT_FROM_UTN.Provincia AS P
        ON P.Provincia_ID = L.Provincia_ID
       AND P.Provincia_Nombre = M.Agente_Provincia

    WHERE M.Agente_Legajo IS NOT NULL

END
GO

CREATE OR ALTER PROCEDURE SELECT_FROM_UTN.Migrar_Aerolineas
AS
BEGIN
    --Se migran las distintas aerolineas que proveen vuelos
    INSERT INTO SELECT_FROM_UTN.Aerolinea(
        Aerolinea_Codigo,
        Aerolinea_Nombre,
        Alianza_ID,
        Pais_ID
    )

    SELECT DISTINCT
        M.Aerolinea_Codigo,
        M.Aerolinea_Nombre,
        A.Alianza_ID,
        P.Pais_ID
    FROM gd_esquema.Maestra M
    JOIN SELECT_FROM_UTN.Alianza A
        ON A.Alianza_Nombre = M.Aerolinea_Alianza
    JOIN SELECT_FROM_UTN.Pais P
        ON P.Pais_Nombre = M.Aerolinea_Pais
    WHERE M.Aerolinea_Codigo IS NOT NULL
END
GO

CREATE OR ALTER PROCEDURE SELECT_FROM_UTN.Migrar_Aeropuertos
AS
BEGIN
    -- Se migran los aeropuertos desde los aeropuertos de salida y llegada y se los unifica
    INSERT INTO SELECT_FROM_UTN.Aeropuerto(
        Aeropuerto_Codigo,
        Aeropuerto_Descripcion,
        Ciudad_ID
    )

    SELECT
        M.Aeropuerto_Salida_Codigo,
        M.Aeropuerto_Salida_Descripcion,
        C.Ciudad_ID

    FROM gd_esquema.Maestra M
    -- Se realiza un doble join para que la ciudad y el pais sean consistentes
    JOIN SELECT_FROM_UTN.Pais P
        ON P.Pais_Nombre = M.Aeropuerto_Salida_Pais

    JOIN SELECT_FROM_UTN.Ciudad C
        ON C.Ciudad_Nombre = M.Aeropuerto_Salida_Ciudad
       AND C.Pais_ID = P.Pais_ID

    WHERE M.Aeropuerto_Salida_Codigo IS NOT NULL

    UNION

    SELECT
        M.Aeropuerto_Llegada_Codigo,
        M.Aeropuerto_Llegada_Descripcion,
        C.Ciudad_ID

    FROM gd_esquema.Maestra M
   
    JOIN SELECT_FROM_UTN.Pais P
        ON P.Pais_Nombre = M.Aeropuerto_Llegada_Pais

    JOIN SELECT_FROM_UTN.Ciudad C
        ON C.Ciudad_Nombre = M.Aeropuerto_Llegada_Ciudad
       AND C.Pais_ID = P.Pais_ID

    WHERE M.Aeropuerto_Llegada_Codigo IS NOT NULL

END
GO

CREATE OR ALTER PROCEDURE SELECT_FROM_UTN.Migrar_Vuelos
AS
BEGIN
    -- Se migran los distintos vuelos de las aerolineas 
    INSERT INTO SELECT_FROM_UTN.Vuelo(
        Vuelo_Fecha_Salida,
        Vuelo_Horario_Salida,
        Vuelo_Fecha_Llegada,
        Vuelo_Horario_Llegada,
        Vuelo_Duracion,
        Vuelo_Precio,
        Vuelo_Incluye_Valija,
        Vuelo_Incluye_Carry,
        Aeropuerto_Llegada_Codigo,
        Aeropuerto_Salida_Codigo,
        Aerolinea_Codigo
    )

    SELECT DISTINCT
        Vuelo_Fecha_Salida,
        Vuelo_Horario_Salida,
        Vuelo_Fecha_Llegada,
        Vuelo_Horario_Llegada,
        Vuelo_Duracion,
        Vuelo_Precio,
        Vuelo_Incluye_Valija,
        Vuelo_Incluye_Carry,
        Aeropuerto_Llegada_Codigo,
        Aeropuerto_Salida_Codigo,
        Aerolinea_Codigo
    FROM gd_esquema.Maestra
    WHERE Vuelo_Fecha_Salida IS NOT NULL
END
GO

CREATE OR ALTER PROCEDURE SELECT_FROM_UTN.Migrar_Hospedajes
AS
BEGIN
    -- Se migran los distintos hospedajes registrados
    INSERT INTO SELECT_FROM_UTN.Hospedaje(
        Ciudad_ID,
        Hospedaje_Direccion,
        Hospedaje_Nombre,
        Hospedaje_Incluye_Desayuno,
        Hospedaje_Check_Out,
        Hospedaje_Check_In
    )

    SELECT DISTINCT
        C.Ciudad_ID,
        M.Hospedaje_Direccion,
        M.Hospedaje_Nombre,
        M.Hospedaje_Incluye_Desayuno,
        M.Hospedaje_Check_Out,
        M.Hospedaje_Check_In

    FROM gd_esquema.Maestra M

    JOIN SELECT_FROM_UTN.Pais P
        ON P.Pais_Nombre = M.Hospedaje_Pais

    JOIN SELECT_FROM_UTN.Ciudad C
        ON C.Ciudad_Nombre = M.Hospedaje_Ciudad
       AND C.Pais_ID = P.Pais_ID

    WHERE M.Hospedaje_Nombre IS NOT NULL

END
GO

CREATE OR ALTER PROCEDURE SELECT_FROM_UTN.Migrar_Habitaciones 
AS
BEGIN

    -- Se migran las distintas habitaciones de hospedajes registrados
    INSERT INTO SELECT_FROM_UTN.Habitacion(
     Habitacion_Precio_Noche,
    Habitacion_Descripcion,
    Habitacion_Nombre,
    Hospedaje_ID
        
    )

    SELECT DISTINCT 
        M.Habitacion_Precio_Noche,
        M.Habitacion_Descripcion,
        M.Habitacion_Nombre,
        HO.Hospedaje_ID
    FROM gd_esquema.Maestra M

    JOIN SELECT_FROM_UTN.Hospedaje HO
        ON HO.Hospedaje_Nombre = M.Hospedaje_Nombre
        AND HO.Hospedaje_Direccion = M.Hospedaje_Direccion

    WHERE M.Habitacion_Nombre IS NOT NULL


END
GO


CREATE OR ALTER PROCEDURE SELECT_FROM_UTN.Migrar_Excursiones
AS
BEGIN
    -- Se migran las distintas excursiones registradas
    INSERT INTO SELECT_FROM_UTN.Excursion(
        Excursion_Nombre,
        Excursion_Duracion,
        Excursion_Precio,
        Excursion_Descripcion,
        Excursion_Horario,
        Proveedor_ID
    )

    SELECT DISTINCT
        M.Excursion_Nombre,
        M.Excursion_Duracion,
        M.Excursion_Precio,
        M.Excursion_Descripcion,
        M.Excursion_Horario,
        P.Proveedor_ID
    FROM gd_esquema.Maestra M
    JOIN SELECT_FROM_UTN.Proveedor P
        ON P.Proveedor_Nombre = M.Proveedor_Nombre
    WHERE M.Excursion_Nombre IS NOT NULL
END
GO


CREATE OR ALTER PROCEDURE SELECT_FROM_UTN.Migrar_Solicitudes
AS
BEGIN
    -- Se migran las distintas solicitudes de propuestas registradas
    INSERT INTO SELECT_FROM_UTN.Solicitud(
        Solicitud_Nro_Solicitud,
        Solicitud_Fecha_Solicitud,
        Solicitud_Fecha_Inicio_Tentativa,
        Solicitud_Fecha_Fin_Tentativa,
        Solicitud_Cant_Pax,
        Solicitud_Observaciones,
        Solicitud_Presupuesto_Estimado,
        Cliente_ID,
        Agente_Legajo
    )

    SELECT DISTINCT
        M.Solicitud_Nro_Solicitud,
        M.Solicitud_Fecha_Solicitud,
        M.Solicitud_Fecha_Inicio_Tentativa,
        M.Solicitud_Fecha_Fin_Tentativa,
        M.Solicitud_Cant_Pax,
        M.Solicitud_Observaciones,
        M.Solicitud_Presupuesto_Estimado,
      C.Cliente_ID,
        M.Agente_Legajo

    FROM gd_esquema.Maestra M

    JOIN SELECT_FROM_UTN.Cliente C
        ON C.Cliente_Dni = M.Cliente_Dni
       AND C.Cliente_Fecha_Nac = M.Cliente_Fecha_Nac

    WHERE M.Solicitud_Nro_Solicitud IS NOT NULL
END
GO


CREATE OR ALTER PROCEDURE SELECT_FROM_UTN.migrar_propuestas
AS
BEGIN
    -- Se migran las distintas propuestas registradas
    INSERT INTO SELECT_FROM_UTN.Propuesta(
        Propuesta_Nro_Propuesta,
        Propuesta_Fecha_Emision,
        Propuesta_Vigencia_Hasta,
        Propuesta_Fecha_Desde,
        Propuesta_Fecha_Hasta,
        Propuesta_Subtotal,
        Propuesta_Descuento,
        Propuesta_Importe_Total,
        Estado_ID,
        Solicitud_Nro_Solicitud,
        Agente_Legajo
    )

    SELECT DISTINCT
        M.Propuesta_Nro_Propuesta,
        M.Propuesta_Fecha_Emision,
        M.Propuesta_Vigencia_Hasta,
        M.Propuesta_Fecha_Desde,
        M.Propuesta_Fecha_Hasta,
        M.Propuesta_Subtotal,
        M.Propuesta_Descuento,
        M.Propuesta_Importe_Total,
        E.Estado_ID,
        M.Solicitud_Nro_Solicitud,
        M.Agente_Legajo

    FROM gd_esquema.Maestra M

    JOIN SELECT_FROM_UTN.Estado_Propuesta E
        ON E.Propuesta_Estado = M.Propuesta_Estado

    WHERE M.Propuesta_Nro_Propuesta IS NOT NULL
END
GO


CREATE OR ALTER PROCEDURE SELECT_FROM_UTN.Migrar_Ventas
AS
BEGIN
    -- Se migran las distintas propuestas registradas
    INSERT INTO SELECT_FROM_UTN.Venta(
        Venta_Nro_Venta,
        Venta_Fecha_Venta,
        Venta_Subtotal,
        Venta_Descuento,
        Venta_Importe_Total,
        Cliente_ID,
        Agente_Legajo,
        Canal_ID,
        Medio_Pago_ID,
        Propuesta_Nro_Propuesta
    )
    SELECT DISTINCT
        M.Venta_Nro_Venta,
        M.Venta_Fecha_Venta,
        M.Venta_Subtotal,
        M.Venta_Descuento,
        M.Venta_Importe_Total,
        C.Cliente_ID,
        M.Agente_Legajo,
        CV.Canal_ID,
        MP.Medio_Pago_ID,
        M.Propuesta_Nro_Propuesta
    FROM gd_esquema.Maestra M
    -- Se realiza una doble corroboracion ya que existen inconcistencias en los DNI
    JOIN SELECT_FROM_UTN.Cliente C
        ON C.Cliente_Dni = M.Cliente_Dni AND C.Cliente_Fecha_Nac = M.Cliente_Fecha_Nac
    JOIN SELECT_FROM_UTN.Canal_Venta CV
        ON CV.Canal_Venta = M.Venta_Canal_Venta
    JOIN SELECT_FROM_UTN.Medio_Pago MP
        ON MP.Valor_Medio_Pago = M.Venta_Medio_Pago
    WHERE M.Venta_Nro_Venta IS NOT NULL;
END
GO


CREATE OR ALTER PROCEDURE SELECT_FROM_UTN.Migrar_Encuestas
AS
BEGIN
    -- Se migran las distintas encuestas registradas
    INSERT INTO SELECT_FROM_UTN.Encuesta(
        Encuesta_Codigo_Encuesta,
        Encuesta_Fecha_Encuesta,
        Encuesta_Comentarios,
        Cliente_ID,
        Agente_Legajo
    )
    SELECT DISTINCT
        M.Encuesta_Codigo_Encuesta,
        M.Encuesta_Fecha_Encuesta,
        M.Encuesta_Comentarios,
        C.Cliente_ID,
        M.Agente_Legajo
    FROM gd_esquema.Maestra M
    JOIN SELECT_FROM_UTN.Cliente C
        ON C.Cliente_Dni = M.Cliente_Dni AND  C.Cliente_Fecha_Nac = M.Cliente_Fecha_Nac
    WHERE M.Encuesta_Codigo_Encuesta IS NOT NULL;
END
GO


CREATE OR ALTER PROCEDURE SELECT_FROM_UTN.Migrar_Detalle_Solicitud
AS
BEGIN
    -- Se migran los distintos detalles de solcitudes registrados
    INSERT INTO SELECT_FROM_UTN.Detalle_Solicitud(
        Detalle_Solicitud_Cant_Dias_Aprox,
        Detalle_Solicitud_Observaciones,
        Solicitud_Nro_Solicitud,
        Ciudad_ID
    )

    SELECT DISTINCT
        M.Detalle_Solicitud_Cant_Dias_Aprox,
        M.Detalle_Solicitud_Observaciones,
        M.Solicitud_Nro_Solicitud,
        C.Ciudad_ID


        FROM gd_esquema.Maestra M
        JOIN SELECT_FROM_UTN.Ciudad C
            ON C.Ciudad_Nombre = M.Detalle_Solicitud_Ciudad
        WHERE M.Solicitud_Nro_Solicitud IS NOT NULL

END
GO

CREATE OR ALTER PROCEDURE SELECT_FROM_UTN.Migrar_Detalle_Encuesta
AS
BEGIN
    -- Se migran los distintos detalles de encuesta registrados
    INSERT INTO SELECT_FROM_UTN.Detalle_Encuesta(
        Encuesta_Codigo_Encuesta,
        Aspecto_ID,
        Detalle_Encuesta_Puntaje
    )

    SELECT DISTINCT
        
        M.Encuesta_Codigo_Encuesta,
        A.Aspecto_ID,
        M.Detalle_Encuesta_Puntaje

        FROM gd_esquema.Maestra M
       JOIN SELECT_FROM_UTN.Aspecto A
           ON M.Aspecto_Aspecto = A.Aspecto_Aspecto

        WHERE M.Encuesta_Codigo_Encuesta IS NOT NULL AND M.Detalle_Encuesta_Puntaje IS NOT NULL
        

END
GO

CREATE OR ALTER PROCEDURE SELECT_FROM_UTN.Migrar_Detalle_Propuesta_Vuelo
AS
BEGIN

    INSERT INTO SELECT_FROM_UTN.Detalle_Propuesta_Vuelo(
        Propuesta_Nro_Propuesta,
        Vuelo_ID,
        Detalle_Propuesta_Vuelo_Cant_Pasajes,
        Detalle_Propuesta_Vuelo_Precio,
        Detalle_Propuesta_Vuelo_Subtotal
    )
    SELECT DISTINCT
        M.Propuesta_Nro_Propuesta,
        V.Vuelo_ID,
        M.Detalle_Propuesta_Vuelo_Cant_Pasajes,
        M.Detalle_Propuesta_Vuelo_Precio,
        M.Detalle_Propuesta_Vuelo_Subtotal

    FROM gd_esquema.Maestra M

    JOIN SELECT_FROM_UTN.Aerolinea A
        ON A.Aerolinea_Codigo = M.Aerolinea_Codigo

    JOIN SELECT_FROM_UTN.Aeropuerto AL
        ON AL.Aeropuerto_Codigo = M.Aeropuerto_Llegada_Codigo

    JOIN SELECT_FROM_UTN.Aeropuerto ASA
        ON ASA.Aeropuerto_Codigo = M.Aeropuerto_Salida_Codigo

    JOIN SELECT_FROM_UTN.Vuelo V
        ON V.Aerolinea_Codigo = A.Aerolinea_Codigo
        AND V.Vuelo_Duracion = M.Vuelo_Duracion
        AND V.Vuelo_Fecha_Llegada = M.Vuelo_Fecha_Llegada
        AND V.Vuelo_Fecha_Salida = M.Vuelo_Fecha_Salida
        AND V.Vuelo_Horario_Llegada = M.Vuelo_Horario_Llegada
        AND V.Vuelo_Horario_Salida = M.Vuelo_Horario_Salida
        AND V.Vuelo_Incluye_Carry = M.Vuelo_Incluye_Carry
        AND V.Vuelo_Incluye_Valija = M.Vuelo_Incluye_Valija
        AND V.Aeropuerto_Llegada_Codigo = AL.Aeropuerto_Codigo
        AND V.Aeropuerto_Salida_Codigo = ASA.Aeropuerto_Codigo

    JOIN SELECT_FROM_UTN.Propuesta P
        ON P.Propuesta_Nro_Propuesta = M.Propuesta_Nro_Propuesta

    WHERE M.Detalle_Propuesta_Vuelo_Cant_Pasajes IS NOT NULL
      AND M.Detalle_Propuesta_Vuelo_Precio IS NOT NULL
      AND M.Detalle_Propuesta_Vuelo_Subtotal IS NOT NULL;

END
GO



CREATE OR ALTER PROCEDURE SELECT_FROM_UTN.Migrar_Detalle_Propuesta_Hospedaje
AS
BEGIN

    INSERT INTO SELECT_FROM_UTN.Detalle_Propuesta_Hospedaje(
        Propuesta_Nro_Propuesta,
        Habitacion_ID,
        Detalle_Propuesta_Hospedaje_Fecha_Desde,
        Detalle_Propuesta_Hospedaje_Fecha_Hasta,
        Detalle_Propuesta_Hospedaje_Cant,
        Detalle_Propuesta_Hospedaje_Precio,
        Detalle_Propuesta_Hospedaje_Subtotal
    )

    SELECT DISTINCT
        M.Propuesta_Nro_Propuesta,
        HA.Habitacion_ID,
        M.Detalle_Propuesta_Hospedaje_Fecha_Desde,
        M.Detalle_Propuesta_Hospedaje_Fecha_Hasta,
        M.Detalle_Propuesta_Hospedaje_Cant,
        M.Detalle_Propuesta_Hospedaje_Precio,
        M.Detalle_Propuesta_Hospedaje_Subtotal

    FROM gd_esquema.Maestra M

    JOIN SELECT_FROM_UTN.Hospedaje HO
        ON HO.Hospedaje_Nombre = M.Hospedaje_Nombre

    JOIN SELECT_FROM_UTN.Habitacion HA
        ON HA.Habitacion_Nombre = M.Habitacion_Nombre
        AND HA.Habitacion_Descripcion = M.Habitacion_Descripcion
        AND HA.Habitacion_Precio_Noche = M.Habitacion_Precio_Noche
        AND HA.Hospedaje_ID = HO.Hospedaje_ID

    JOIN SELECT_FROM_UTN.Propuesta P
        ON P.Propuesta_Nro_Propuesta = M.Propuesta_Nro_Propuesta

    WHERE M.Detalle_Propuesta_Hospedaje_Fecha_Desde IS NOT NULL
      AND M.Detalle_Propuesta_Hospedaje_Fecha_Hasta IS NOT NULL
      AND M.Detalle_Propuesta_Hospedaje_Cant IS NOT NULL
      AND M.Detalle_Propuesta_Hospedaje_Precio IS NOT NULL
      AND M.Detalle_Propuesta_Hospedaje_Subtotal IS NOT NULL;

END
GO


CREATE OR ALTER PROCEDURE SELECT_FROM_UTN.Migrar_Detalle_Venta_Vuelo
AS
BEGIN
    -- Se migran los distintos detalles de venta de vuelo registrados
    INSERT INTO SELECT_FROM_UTN.Detalle_Venta_Vuelo(
    Venta_Nro_Venta,
    Vuelo_ID,
    Detalle_Venta_Vuelo_Cantidad_Pasajes,
    Detalle_Venta_Vuelo_Precio_Unitario,
    Detalle_Venta_Vuelo_Subtotal ,
    Detalle_Venta_Vuelo_Cod_Reserva
    
    )

    SELECT DISTINCT
        M.Venta_Nro_Venta,
        V.Vuelo_ID,
        M.Detalle_Venta_Vuelo_Cantidad_Pasajes,
        M.Detalle_Venta_Vuelo_Precio_Unitario,
        M.Detalle_Venta_Vuelo_Subtotal ,
        M.Detalle_Venta_Vuelo_Cod_Reserva
      

        FROM gd_esquema.Maestra M 
        JOIN SELECT_FROM_UTN.Venta VE
        ON VE.Venta_Nro_Venta = M.Venta_Nro_Venta
        JOIN SELECT_FROM_UTN.Vuelo V
        ON  V.Vuelo_Duracion = M.Vuelo_Duracion
            AND V.Aerolinea_Codigo = M.Aerolinea_Codigo
            AND V.Aeropuerto_Llegada_Codigo = M.Aeropuerto_Llegada_Codigo
            AND V.Aeropuerto_Salida_Codigo = M.Aeropuerto_Salida_Codigo
            AND V.Vuelo_Fecha_Llegada = M.Vuelo_Fecha_Llegada
            AND V.Vuelo_Fecha_Salida = M.Vuelo_Fecha_Salida
            AND V.Vuelo_Horario_Llegada = M.Vuelo_Horario_Llegada
            AND V.Vuelo_Horario_Salida = M.Vuelo_Horario_Salida

        WHERE M.Venta_Nro_Venta IS NOT NULL
           
        

END
GO

CREATE OR ALTER PROCEDURE SELECT_FROM_UTN.Migrar_Detalle_Venta_Hospedaje
AS
BEGIN
     -- Se migran los distintos detalles de venta de hospedaje registrados
    INSERT INTO SELECT_FROM_UTN.Detalle_Venta_Hospedaje(
    Venta_Nro_Venta,
    Habitacion_ID,

    Detalle_Venta_Hospedaje_Fecha_Desde ,
    Detalle_Venta_Hospedaje_Fecha_Hasta,

    Detalle_Venta_Hospedaje_Cantidad,
    Detalle_Venta_Hospedaje_Precio_Unitario ,
    Detalle_Venta_Hospedaje_Subtotal ,
    Detalle_Venta_Hospedaje_Cod_Reserva 
    
    
    )

    SELECT DISTINCT
        M.Venta_Nro_Venta,
        HA.Habitacion_ID,

        M.Detalle_Venta_Hospedaje_Fecha_Desde ,
        M.Detalle_Venta_Hospedaje_Fecha_Hasta,

        M.Detalle_Venta_Hospedaje_Cantidad,
        M.Detalle_Venta_Hospedaje_Precio_Unitario ,
        M.Detalle_Venta_Hospedaje_Subtotal ,
        M.Detalle_Venta_Hospedaje_Cod_Reserva 
        
      

        FROM gd_esquema.Maestra M 
        JOIN SELECT_FROM_UTN.Venta VE
            ON VE.Venta_Nro_Venta = M.Venta_Nro_Venta
        JOIN SELECT_FROM_UTN.Hospedaje HO
            ON HO.Hospedaje_Nombre = M.Hospedaje_Nombre
            AND HO.Hospedaje_Direccion = M.Hospedaje_Direccion
        JOIN SELECT_FROM_UTN.Habitacion HA
            ON HA.Habitacion_Nombre = M.Habitacion_Nombre
                AND HA.Habitacion_Descripcion = M.Habitacion_Descripcion
                AND HA.Hospedaje_ID = HO.Hospedaje_ID
        

        WHERE M.Venta_Nro_Venta IS NOT NULL
           
        

END
GO

CREATE OR ALTER PROCEDURE SELECT_FROM_UTN.Migrar_Detalle_Venta_Excursion
AS
BEGIN
    -- Migra el detalle de excursiones por venta desde la tabla Maestra
    -- se resuelve la excursion mediante JOIN por nombre, descripcion y horario
    INSERT INTO SELECT_FROM_UTN.Detalle_Venta_Excursion(
    Venta_Nro_Venta,
    Excursion_ID,

    Detalle_Venta_Excursion_Fecha_Reserva ,

    Detalle_Venta_Excursion_Cant ,
    Detalle_Venta_Excursion_Precio_Unitario,
    Detalle_Venta_Excursion_Subtotal ,
    Detalle_Venta_Excursion_Cod_Reserva 
     
    
    
    )

    SELECT DISTINCT
        M.Venta_Nro_Venta, 
        E.Excursion_ID,
        M.Detalle_Venta_Excursion_Fecha_Reserva ,
        M.Detalle_Venta_Excursion_Cant ,
        M.Detalle_Venta_Excursion_Precio_Unitario,
        M.Detalle_Venta_Excursion_Subtotal ,
        M.Detalle_Venta_Excursion_Cod_Reserva
        
      

        FROM gd_esquema.Maestra M 
        JOIN SELECT_FROM_UTN.Venta VE
            ON VE.Venta_Nro_Venta = M.Venta_Nro_Venta
        JOIN SELECT_FROM_UTN.Excursion E
            ON E.Excursion_Nombre = M.Excursion_Nombre
                AND E.Excursion_Descripcion = M.Excursion_Descripcion
                AND E.Excursion_Horario = M.Excursion_Horario

        WHERE M.Venta_Nro_Venta IS NOT NULL
           
        

END
GO
--  Independientes
EXEC SELECT_FROM_UTN.Migracion_Pais
EXEC SELECT_FROM_UTN.Migracion_Provincia
EXEC SELECT_FROM_UTN.Migracion_Alianza
EXEC SELECT_FROM_UTN.Migracion_Canal_Venta
EXEC SELECT_FROM_UTN.Migracion_Medio_Pago
EXEC SELECT_FROM_UTN.Migracion_Aspecto
EXEC SELECT_FROM_UTN.Migracion_Proveedor
EXEC SELECT_FROM_UTN.Migracion_Estado
GO

--  Dependen de Pais/Provincia
EXEC SELECT_FROM_UTN.Migrar_localidades
EXEC SELECT_FROM_UTN.Migrar_ciudades
GO

--  Dependen de Pais/Ciudad/Alianza
EXEC SELECT_FROM_UTN.Migrar_Aerolineas
EXEC SELECT_FROM_UTN.Migrar_Aeropuertos
EXEC SELECT_FROM_UTN.Migrar_Hospedajes
GO

--  Dependen de lo anterior
EXEC SELECT_FROM_UTN.Migrar_Vuelos
EXEC SELECT_FROM_UTN.Migrar_Habitaciones
EXEC SELECT_FROM_UTN.Migrar_Excursiones
GO

--  Dependen de Localidad
EXEC SELECT_FROM_UTN.migrar_agencias
GO
-- Dependen Localidad/Agencia
EXEC SELECT_FROM_UTN.Migrar_Agentes
EXEC SELECT_FROM_UTN.Migrar_Clientes
GO

--  Dependen de Cliente/Agente
EXEC SELECT_FROM_UTN.Migrar_Solicitudes
EXEC SELECT_FROM_UTN.Migrar_Encuestas
GO

--  Dependen de Solicitud/Estado/Agente
EXEC SELECT_FROM_UTN.migrar_propuestas
EXEC SELECT_FROM_UTN.Migrar_Detalle_Solicitud
GO

--  Dependen de Cliente/Agente/Canal/MedioPago/Propuesta
EXEC SELECT_FROM_UTN.Migrar_Ventas
GO

--  Detalles de venta 
EXEC SELECT_FROM_UTN.Migrar_Detalle_Venta_Vuelo
EXEC SELECT_FROM_UTN.Migrar_Detalle_Venta_Hospedaje
EXEC SELECT_FROM_UTN.Migrar_Detalle_Venta_Excursion
GO

--  Detalles de propuesta 
EXEC SELECT_FROM_UTN.Migrar_Detalle_Propuesta_Vuelo
EXEC SELECT_FROM_UTN.Migrar_Detalle_Propuesta_Hospedaje
GO

--  Detalles de encuesta 
EXEC SELECT_FROM_UTN.Migrar_Detalle_Encuesta
GO


