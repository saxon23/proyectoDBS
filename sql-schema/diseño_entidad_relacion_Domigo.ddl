-- Generado por Oracle SQL Developer Data Modeler 24.3.1.351.0831
--   en:        2026-10-27 11:07:05 CST
--   sitio:      Oracle Database 21c
--   tipo:      Oracle Database 21c



-- predefined type, no DDL - MDSYS.SDO_GEOMETRY

-- predefined type, no DDL - XMLTYPE

CREATE TABLE ADMINISTRADOR 
    ( 
     id_usuario   INTEGER  NOT NULL , 
     nivel_acceso VARCHAR2 (50) , 
     id_supervisa INTEGER 
    ) 
;

ALTER TABLE ADMINISTRADOR 
    ADD CONSTRAINT ADMINISTRADOR_PK PRIMARY KEY ( id_usuario ) ;

CREATE TABLE ASIGNACION_VEHICULO 
    ( 
     id_repartidor INTEGER  NOT NULL , 
     id_vehiculo   INTEGER  NOT NULL , 
     fecha_inicio  DATE  NOT NULL , 
     fecha_fin     DATE 
    ) 
;

ALTER TABLE ASIGNACION_VEHICULO 
    ADD CONSTRAINT ASIG_VEH_PK PRIMARY KEY ( id_repartidor, id_vehiculo, fecha_inicio ) ;

CREATE TABLE CATEGORIA 
    ( 
     id_categoria       INTEGER  NOT NULL , 
     nombre             VARCHAR2 (100) , 
     id_categoria_padre INTEGER 
    ) 
;

ALTER TABLE CATEGORIA 
    ADD CONSTRAINT CATEGORIA_PK PRIMARY KEY ( id_categoria ) ;

CREATE TABLE CLIENTE 
    ( 
     id_usuario       INTEGER  NOT NULL , 
     puntos_fidelidad INTEGER , 
     fecha_nacimiento DATE 
    ) 
;

ALTER TABLE CLIENTE 
    ADD CONSTRAINT CLIENTE_PK PRIMARY KEY ( id_usuario ) ;

CREATE TABLE CUENTA_PAGO 
    ( 
     id_cliente            INTEGER  NOT NULL , 
     saldo_favor           NUMBER (10,2) , 
     metodo_predeterminado VARCHAR2 (50) 
    ) 
;

ALTER TABLE CUENTA_PAGO 
    ADD CONSTRAINT CUENTA_PAGO_PK PRIMARY KEY ( id_cliente ) ;

CREATE TABLE DETALLE_PEDIDO 
    ( 
     id_pedido       INTEGER  NOT NULL , 
     num_linea       INTEGER  NOT NULL , 
     id_producto     INTEGER  NOT NULL , 
     cantidad        INTEGER , 
     precio_unitario NUMBER (10,2) , 
     notas           VARCHAR2 (255) 
    ) 
;

ALTER TABLE DETALLE_PEDIDO 
    ADD CONSTRAINT DETALLE_PEDIDO_PK PRIMARY KEY ( id_pedido, num_linea ) ;

CREATE TABLE DIRECCION 
    ( 
     id_direccion INTEGER  NOT NULL , 
     id_cliente   INTEGER  NOT NULL , 
     alias        VARCHAR2 (50) , 
     calle        VARCHAR2 (255) , 
     ciudad       VARCHAR2 (100) 
    ) 
;

ALTER TABLE DIRECCION 
    ADD CONSTRAINT DIRECCION_PK PRIMARY KEY ( id_direccion ) ;

CREATE TABLE ENTREGA 
    ( 
     id_pedido     INTEGER  NOT NULL , 
     id_repartidor INTEGER  NOT NULL , 
     hora_salida   TIMESTAMP , 
     hora_llegada  TIMESTAMP , 
     distancia_km  NUMBER (10,2) 
    ) 
;

ALTER TABLE ENTREGA 
    ADD CONSTRAINT ENTREGA_PK PRIMARY KEY ( id_pedido ) ;

CREATE TABLE ESCALAMIENTO 
    ( 
     id_escalamiento  INTEGER  NOT NULL , 
     id_ticket        INTEGER  NOT NULL , 
     id_admin_destino INTEGER  NOT NULL , 
     fecha            TIMESTAMP , 
     motivo           VARCHAR2 (255) 
    ) 
;

ALTER TABLE ESCALAMIENTO 
    ADD CONSTRAINT ESCALAMIENTO_PK PRIMARY KEY ( id_escalamiento ) ;

CREATE TABLE HISTORIAL_ESTADO 
    ( 
     id_pedido  INTEGER  NOT NULL , 
     fecha_hora TIMESTAMP  NOT NULL , 
     estado     VARCHAR2 (50) 
    ) 
;

ALTER TABLE HISTORIAL_ESTADO 
    ADD CONSTRAINT HISTORIAL_ESTADO_PK PRIMARY KEY ( id_pedido, fecha_hora ) ;

CREATE TABLE HORARIO 
    ( 
     id_sucursal   INTEGER  NOT NULL , 
     dia_semana    VARCHAR2 (15)  NOT NULL , 
     hora_apertura VARCHAR2 (10) , 
     hora_cierre   VARCHAR2 (10) 
    ) 
;

ALTER TABLE HORARIO 
    ADD CONSTRAINT HORARIO_PK PRIMARY KEY ( id_sucursal, dia_semana ) ;

CREATE TABLE INGREDIENTE 
    ( 
     id_ingrediente INTEGER  NOT NULL , 
     nombre         VARCHAR2 (100) , 
     es_alergeno    NUMBER (1) 
    ) 
;

ALTER TABLE INGREDIENTE 
    ADD CONSTRAINT INGREDIENTE_PK PRIMARY KEY ( id_ingrediente ) ;

CREATE TABLE MARCA 
    ( 
     id_marca    INTEGER  NOT NULL , 
     nombre      VARCHAR2 (100) , 
     tipo_cocina VARCHAR2 (100) , 
     rfc         VARCHAR2 (20) 
    ) 
;

ALTER TABLE MARCA 
    ADD CONSTRAINT MARCA_PK PRIMARY KEY ( id_marca ) ;

ALTER TABLE MARCA 
    ADD CONSTRAINT MARCA_RFC_UK UNIQUE ( rfc ) ;

CREATE TABLE METODO_PAGO 
    ( 
     id_metodo INTEGER  NOT NULL , 
     nombre    VARCHAR2 (50) 
    ) 
;

ALTER TABLE METODO_PAGO 
    ADD CONSTRAINT METODO_PAGO_PK PRIMARY KEY ( id_metodo ) ;

CREATE TABLE PAGO 
    ( 
     id_pago   INTEGER  NOT NULL , 
     id_pedido INTEGER  NOT NULL , 
     id_metodo INTEGER  NOT NULL , 
     monto     NUMBER (10,2) , 
     fecha     TIMESTAMP , 
     estado    VARCHAR2 (50) 
    ) 
;

ALTER TABLE PAGO 
    ADD CONSTRAINT PAGO_PK PRIMARY KEY ( id_pago ) ;

CREATE TABLE PEDIDO 
    ( 
     id_pedido    INTEGER  NOT NULL , 
     id_cliente   INTEGER  NOT NULL , 
     id_sucursal  INTEGER  NOT NULL , 
     id_direccion INTEGER  NOT NULL , 
     tipo         VARCHAR2 (50) , 
     fecha_hora   TIMESTAMP , 
     costo_envio  NUMBER (10,2) , 
     total        NUMBER (10,2) 
    ) 
;

ALTER TABLE PEDIDO 
    ADD CONSTRAINT PEDIDO_PK PRIMARY KEY ( id_pedido ) ;

CREATE TABLE PEDIDO_PROMOCION 
    ( 
     id_pedido        INTEGER  NOT NULL , 
     id_promocion     INTEGER  NOT NULL , 
     monto_descontado NUMBER (10,2) 
    ) 
;

ALTER TABLE PEDIDO_PROMOCION 
    ADD CONSTRAINT PEDIDO_PROMOCION_PK PRIMARY KEY ( id_pedido, id_promocion ) ;

CREATE TABLE PRODUCTO 
    ( 
     id_producto INTEGER  NOT NULL , 
     id_marca    INTEGER  NOT NULL , 
     nombre      VARCHAR2 (150) , 
     descripcion VARCHAR2 (255) , 
     precio_base NUMBER (10,2) 
    ) 
;

ALTER TABLE PRODUCTO 
    ADD CONSTRAINT PRODUCTO_PK PRIMARY KEY ( id_producto ) ;

CREATE TABLE PRODUCTO_CATEGORIA 
    ( 
     id_producto  INTEGER  NOT NULL , 
     id_categoria INTEGER  NOT NULL 
    ) 
;

ALTER TABLE PRODUCTO_CATEGORIA 
    ADD CONSTRAINT PROD_CAT_PK PRIMARY KEY ( id_producto, id_categoria ) ;

CREATE TABLE PRODUCTO_INGREDIENTE 
    ( 
     id_producto    INTEGER  NOT NULL , 
     id_ingrediente INTEGER  NOT NULL , 
     cantidad       NUMBER (10,2) , 
     unidad         VARCHAR2 (20) 
    ) 
;

ALTER TABLE PRODUCTO_INGREDIENTE 
    ADD CONSTRAINT PROD_ING_PK PRIMARY KEY ( id_producto, id_ingrediente ) ;

CREATE TABLE PROMOCION 
    ( 
     id_promocion    INTEGER  NOT NULL , 
     codigo          VARCHAR2 (50) , 
     tipo_descuento  VARCHAR2 (50) , 
     valor_descuento NUMBER (10,2) , 
     vigencia_inicio DATE , 
     vigencia_fin    DATE 
    ) 
;

ALTER TABLE PROMOCION 
    ADD CONSTRAINT PROMOCION_PK PRIMARY KEY ( id_promocion ) ;

ALTER TABLE PROMOCION 
    ADD CONSTRAINT PROMOCION_COD_UK UNIQUE ( codigo ) ;

CREATE TABLE PROMOCION_CATEGORIA 
    ( 
     id_promocion INTEGER  NOT NULL , 
     id_categoria INTEGER  NOT NULL 
    ) 
;

ALTER TABLE PROMOCION_CATEGORIA 
    ADD CONSTRAINT PROM_CAT_PK PRIMARY KEY ( id_promocion, id_categoria ) ;

CREATE TABLE PROMOCION_MARCA 
    ( 
     id_promocion INTEGER  NOT NULL , 
     id_marca     INTEGER  NOT NULL 
    ) 
;

ALTER TABLE PROMOCION_MARCA 
    ADD CONSTRAINT PROM_MARCA_PK PRIMARY KEY ( id_promocion, id_marca ) ;

CREATE TABLE PROMOCION_PRODUCTO 
    ( 
     id_promocion INTEGER  NOT NULL , 
     id_producto  INTEGER  NOT NULL 
    ) 
;

ALTER TABLE PROMOCION_PRODUCTO 
    ADD CONSTRAINT PROM_PROD_PK PRIMARY KEY ( id_promocion, id_producto ) ;

CREATE TABLE PROPINA 
    ( 
     id_propina    INTEGER  NOT NULL , 
     id_pedido     INTEGER  NOT NULL , 
     id_repartidor INTEGER  NOT NULL , 
     monto         NUMBER (10,2) , 
     fecha         TIMESTAMP 
    ) 
;

ALTER TABLE PROPINA 
    ADD CONSTRAINT PROPINA_PK PRIMARY KEY ( id_propina ) ;

CREATE TABLE REPARTIDOR 
    ( 
     id_usuario        INTEGER  NOT NULL , 
     num_licencia      VARCHAR2 (50) , 
     calificacion_prom NUMBER (10,2) , 
     estado            VARCHAR2 (50) 
    ) 
;

ALTER TABLE REPARTIDOR 
    ADD CONSTRAINT REPARTIDOR_PK PRIMARY KEY ( id_usuario ) ;

CREATE TABLE RESENA_PRODUCTO 
    ( 
     id_resena    INTEGER  NOT NULL , 
     id_pedido    INTEGER  NOT NULL , 
     id_producto  INTEGER  NOT NULL , 
     calificacion INTEGER , 
     comentario   VARCHAR2 (255) 
    ) 
;

ALTER TABLE RESENA_PRODUCTO 
    ADD CONSTRAINT RES_PROD_PK PRIMARY KEY ( id_resena ) ;

CREATE TABLE RESENA_REPARTIDOR 
    ( 
     id_resena     INTEGER  NOT NULL , 
     id_pedido     INTEGER  NOT NULL , 
     id_repartidor INTEGER  NOT NULL , 
     calificacion  INTEGER , 
     comentario    VARCHAR2 (255) 
    ) 
;

ALTER TABLE RESENA_REPARTIDOR 
    ADD CONSTRAINT RES_REP_PK PRIMARY KEY ( id_resena ) ;

CREATE TABLE RESENA_SUCURSAL 
    ( 
     id_resena    INTEGER  NOT NULL , 
     id_pedido    INTEGER  NOT NULL , 
     id_sucursal  INTEGER  NOT NULL , 
     calificacion INTEGER , 
     comentario   VARCHAR2 (255) 
    ) 
;

ALTER TABLE RESENA_SUCURSAL 
    ADD CONSTRAINT RES_SUC_PK PRIMARY KEY ( id_resena ) ;

CREATE TABLE SUCURSAL 
    ( 
     id_sucursal          INTEGER  NOT NULL , 
     id_marca             INTEGER  NOT NULL , 
     id_admin_responsable INTEGER , 
     direccion            VARCHAR2 (255) , 
     ciudad               VARCHAR2 (100) 
    ) 
;

ALTER TABLE SUCURSAL 
    ADD CONSTRAINT SUCURSAL_PK PRIMARY KEY ( id_sucursal ) ;

CREATE TABLE SUCURSAL_PRODUCTO 
    ( 
     id_sucursal     INTEGER  NOT NULL , 
     id_producto     INTEGER  NOT NULL , 
     precio_sucursal NUMBER (10,2) , 
     stock           INTEGER , 
     disponible      NUMBER (1) 
    ) 
;

ALTER TABLE SUCURSAL_PRODUCTO 
    ADD CONSTRAINT SUC_PROD_PK PRIMARY KEY ( id_sucursal, id_producto ) ;

CREATE TABLE TICKET_SOPORTE 
    ( 
     id_ticket        INTEGER  NOT NULL , 
     id_pedido        INTEGER  NOT NULL , 
     id_admin_atiende INTEGER , 
     asunto           VARCHAR2 (100) , 
     estado           VARCHAR2 (50) , 
     fecha_apertura   TIMESTAMP 
    ) 
;

ALTER TABLE TICKET_SOPORTE 
    ADD CONSTRAINT TICKET_SOPORTE_PK PRIMARY KEY ( id_ticket ) ;

CREATE TABLE USUARIO 
    ( 
     id_usuario      INTEGER  NOT NULL , 
     nombre_completo VARCHAR2 (255) , 
     correo          VARCHAR2 (100) , 
     telefono        VARCHAR2 (20) , 
     fecha_registro  DATE 
    ) 
;

ALTER TABLE USUARIO 
    ADD CONSTRAINT USUARIO_PK PRIMARY KEY ( id_usuario ) ;

ALTER TABLE USUARIO 
    ADD CONSTRAINT USUARIO_CORREO_UK UNIQUE ( correo ) ;

ALTER TABLE USUARIO 
    ADD CONSTRAINT USUARIO_TEL_UK UNIQUE ( telefono ) ;

CREATE TABLE VEHICULO 
    ( 
     id_vehiculo INTEGER  NOT NULL , 
     id_sucursal INTEGER  NOT NULL , 
     placa       VARCHAR2 (20) , 
     capacidad   NUMBER (10,2) , 
     activo      NUMBER (1) 
    ) 
;

ALTER TABLE VEHICULO 
    ADD CONSTRAINT VEHICULO_PK PRIMARY KEY ( id_vehiculo ) ;

ALTER TABLE VEHICULO 
    ADD CONSTRAINT VEHICULO_PLACA_UK UNIQUE ( placa ) ;

-- Doble lectura (Módulo 1: Usuarios, direcciones, restaurantes y horarios): ADMINISTRADOR [supervisa a] ADMINISTRADOR | ADMINISTRADOR [es supervisado por] ADMINISTRADOR
ALTER TABLE ADMINISTRADOR 
    ADD CONSTRAINT FK_ADMIN_SUPERVISA FOREIGN KEY 
    ( 
     id_supervisa
    ) 
    REFERENCES ADMINISTRADOR 
    ( 
     id_usuario
    ) 
;

-- Doble lectura (Módulo 1: Usuarios, direcciones, restaurantes y horarios): USUARIO [puede ser un] ADMINISTRADOR | ADMINISTRADOR [es un] USUARIO
ALTER TABLE ADMINISTRADOR 
    ADD CONSTRAINT FK_ADMIN_USUARIO FOREIGN KEY 
    ( 
     id_usuario
    ) 
    REFERENCES USUARIO 
    ( 
     id_usuario
    ) 
;

-- Doble lectura (Módulo 3: Pedidos, entregas y vehículos): REPARTIDOR [recibe / tiene] ASIGNACION_VEHICULO | ASIGNACION_VEHICULO [es asignada a] REPARTIDOR
ALTER TABLE ASIGNACION_VEHICULO 
    ADD CONSTRAINT FK_ASIGVEH_REP FOREIGN KEY 
    ( 
     id_repartidor
    ) 
    REFERENCES REPARTIDOR 
    ( 
     id_usuario
    ) 
;

-- Doble lectura (Módulo 3: Pedidos, entregas y vehículos): VEHICULO [es usado en] ASIGNACION_VEHICULO | ASIGNACION_VEHICULO [involucra a] VEHICULO
ALTER TABLE ASIGNACION_VEHICULO 
    ADD CONSTRAINT FK_ASIGVEH_VEH FOREIGN KEY 
    ( 
     id_vehiculo
    ) 
    REFERENCES VEHICULO 
    ( 
     id_vehiculo
    ) 
;

-- Doble lectura (Módulo 2: Catálogo y menú): CATEGORIA [contiene / agrupa a] CATEGORIA | CATEGORIA [es subcategoría de] CATEGORIA
ALTER TABLE CATEGORIA 
    ADD CONSTRAINT FK_CATEGORIA_PADRE FOREIGN KEY 
    ( 
     id_categoria_padre
    ) 
    REFERENCES CATEGORIA 
    ( 
     id_categoria
    ) 
;

-- Doble lectura (Módulo 1: Usuarios, direcciones, restaurantes y horarios): USUARIO [puede ser un] CLIENTE | CLIENTE [es un] USUARIO
ALTER TABLE CLIENTE 
    ADD CONSTRAINT FK_CLIENTE_USUARIO FOREIGN KEY 
    ( 
     id_usuario
    ) 
    REFERENCES USUARIO 
    ( 
     id_usuario
    ) 
;

-- Doble lectura (Módulo 1: Usuarios, direcciones, restaurantes y horarios): CLIENTE [posee] CUENTA_PAGO | CUENTA_PAGO [pertenece a] CLIENTE
ALTER TABLE CUENTA_PAGO 
    ADD CONSTRAINT FK_CUENTA_CLIENTE FOREIGN KEY 
    ( 
     id_cliente
    ) 
    REFERENCES CLIENTE 
    ( 
     id_usuario
    ) 
;

-- Doble lectura (Módulo 3: Pedidos, entregas y vehículos): PEDIDO [contiene] DETALLE_PEDIDO | DETALLE_PEDIDO [forma parte de] PEDIDO
ALTER TABLE DETALLE_PEDIDO 
    ADD CONSTRAINT FK_DETPED_PEDIDO FOREIGN KEY 
    ( 
     id_pedido
    ) 
    REFERENCES PEDIDO 
    ( 
     id_pedido
    ) 
;

-- Doble lectura (Módulo 3: Pedidos, entregas y vehículos): PRODUCTO [aparece en] DETALLE_PEDIDO | DETALLE_PEDIDO [incluye] PRODUCTO
ALTER TABLE DETALLE_PEDIDO 
    ADD CONSTRAINT FK_DETPED_PROD FOREIGN KEY 
    ( 
     id_producto
    ) 
    REFERENCES PRODUCTO 
    ( 
     id_producto
    ) 
;

-- Doble lectura (Módulo 1: Usuarios, direcciones, restaurantes y horarios): CLIENTE [registra] DIRECCION | DIRECCION [pertenece a / es registrada por] CLIENTE
ALTER TABLE DIRECCION 
    ADD CONSTRAINT FK_DIREC_CLIENTE FOREIGN KEY 
    ( 
     id_cliente
    ) 
    REFERENCES CLIENTE 
    ( 
     id_usuario
    ) 
;

-- Doble lectura (Módulo 3: Pedidos, entregas y vehículos): PEDIDO [genera] ENTREGA | ENTREGA [corresponde a] PEDIDO
ALTER TABLE ENTREGA 
    ADD CONSTRAINT FK_ENTREGA_PEDIDO FOREIGN KEY 
    ( 
     id_pedido
    ) 
    REFERENCES PEDIDO 
    ( 
     id_pedido
    ) 
;

-- Doble lectura (Módulo 3: Pedidos, entregas y vehículos): REPARTIDOR [realiza] ENTREGA | ENTREGA [es realizada por] REPARTIDOR
ALTER TABLE ENTREGA 
    ADD CONSTRAINT FK_ENTREGA_REPART FOREIGN KEY 
    ( 
     id_repartidor
    ) 
    REFERENCES REPARTIDOR 
    ( 
     id_usuario
    ) 
;

-- Doble lectura (Módulo 5: Reseñas y soporte): ADMINISTRADOR [recibe] ESCALAMIENTO | ESCALAMIENTO [es asignado a] ADMINISTRADOR
ALTER TABLE ESCALAMIENTO 
    ADD CONSTRAINT FK_ESCALA_ADMIN FOREIGN KEY 
    ( 
     id_admin_destino
    ) 
    REFERENCES ADMINISTRADOR 
    ( 
     id_usuario
    ) 
;

-- Doble lectura (Módulo 5: Reseñas y soporte): TICKET_SOPORTE [se escala mediante] ESCALAMIENTO | ESCALAMIENTO [pertenece a] TICKET_SOPORTE
ALTER TABLE ESCALAMIENTO 
    ADD CONSTRAINT FK_ESCALA_TICKET FOREIGN KEY 
    ( 
     id_ticket
    ) 
    REFERENCES TICKET_SOPORTE 
    ( 
     id_ticket
    ) 
;

-- Doble lectura (Módulo 3: Pedidos, entregas y vehículos): PEDIDO [registra] HISTORIAL_ESTADO | HISTORIAL_ESTADO [pertenece a] PEDIDO
ALTER TABLE HISTORIAL_ESTADO 
    ADD CONSTRAINT FK_HISTEST_PEDIDO FOREIGN KEY 
    ( 
     id_pedido
    ) 
    REFERENCES PEDIDO 
    ( 
     id_pedido
    ) 
;

-- Doble lectura (Módulo 1: Usuarios, direcciones, restaurantes y horarios): SUCURSAL [define] HORARIO | HORARIO [corresponde a] SUCURSAL
ALTER TABLE HORARIO 
    ADD CONSTRAINT FK_HORARIO_SUCURSAL FOREIGN KEY 
    ( 
     id_sucursal
    ) 
    REFERENCES SUCURSAL 
    ( 
     id_sucursal
    ) 
;

-- Doble lectura (Módulo 4: Pagos, propinas y promociones): METODO_PAGO [se usa en] PAGO | PAGO [utiliza] METODO_PAGO
ALTER TABLE PAGO 
    ADD CONSTRAINT FK_PAGO_METODO FOREIGN KEY 
    ( 
     id_metodo
    ) 
    REFERENCES METODO_PAGO 
    ( 
     id_metodo
    ) 
;

-- Doble lectura (Módulo 4: Pagos, propinas y promociones): PEDIDO [se paga con] PAGO | PAGO [liquida / cubre] PEDIDO
ALTER TABLE PAGO 
    ADD CONSTRAINT FK_PAGO_PEDIDO FOREIGN KEY 
    ( 
     id_pedido
    ) 
    REFERENCES PEDIDO 
    ( 
     id_pedido
    ) 
;

-- Doble lectura (Módulo 3: Pedidos, entregas y vehículos): CLIENTE [realiza] PEDIDO | PEDIDO [es realizado por] CLIENTE
ALTER TABLE PEDIDO 
    ADD CONSTRAINT FK_PEDIDO_CLIENTE FOREIGN KEY 
    ( 
     id_cliente
    ) 
    REFERENCES CLIENTE 
    ( 
     id_usuario
    ) 
;

-- Doble lectura (Módulo 3: Pedidos, entregas y vehículos): DIRECCION [es destino de] PEDIDO | PEDIDO [tiene como destino] DIRECCION
ALTER TABLE PEDIDO 
    ADD CONSTRAINT FK_PEDIDO_DIRECCION FOREIGN KEY 
    ( 
     id_direccion
    ) 
    REFERENCES DIRECCION 
    ( 
     id_direccion
    ) 
;

-- Doble lectura (Módulo 3: Pedidos, entregas y vehículos): SUCURSAL [prepara] PEDIDO | PEDIDO [es preparado por] SUCURSAL
ALTER TABLE PEDIDO 
    ADD CONSTRAINT FK_PEDIDO_SUCURSAL FOREIGN KEY 
    ( 
     id_sucursal
    ) 
    REFERENCES SUCURSAL 
    ( 
     id_sucursal
    ) 
;

-- Doble lectura (Módulo 4: Pagos, propinas y promociones): PEDIDO [aplica] PEDIDO_PROMOCION | PEDIDO_PROMOCION [se aplica en] PEDIDO
ALTER TABLE PEDIDO_PROMOCION 
    ADD CONSTRAINT FK_PEDPROM_PEDIDO FOREIGN KEY 
    ( 
     id_pedido
    ) 
    REFERENCES PEDIDO 
    ( 
     id_pedido
    ) 
;

-- Doble lectura (Módulo 4: Pagos, propinas y promociones): PROMOCION [se usa en] PEDIDO_PROMOCION | PEDIDO_PROMOCION [utiliza] PROMOCION
ALTER TABLE PEDIDO_PROMOCION 
    ADD CONSTRAINT FK_PEDPROM_PROMOCION FOREIGN KEY 
    ( 
     id_promocion
    ) 
    REFERENCES PROMOCION 
    ( 
     id_promocion
    ) 
;

-- Doble lectura (Módulo 2: Catálogo y menú): CATEGORIA [agrupa a] PRODUCTO_CATEGORIA | PRODUCTO_CATEGORIA [corresponde a] CATEGORIA
ALTER TABLE PRODUCTO_CATEGORIA 
    ADD CONSTRAINT FK_PRODCAT_CAT FOREIGN KEY 
    ( 
     id_categoria
    ) 
    REFERENCES CATEGORIA 
    ( 
     id_categoria
    ) 
;

-- Doble lectura (Módulo 2: Catálogo y menú): PRODUCTO [pertenece a / se clasifica en] PRODUCTO_CATEGORIA | PRODUCTO_CATEGORIA [clasifica a] PRODUCTO
ALTER TABLE PRODUCTO_CATEGORIA 
    ADD CONSTRAINT FK_PRODCAT_PROD FOREIGN KEY 
    ( 
     id_producto
    ) 
    REFERENCES PRODUCTO 
    ( 
     id_producto
    ) 
;

-- Doble lectura (Módulo 2: Catálogo y menú): INGREDIENTE [se usa en] PRODUCTO_INGREDIENTE | PRODUCTO_INGREDIENTE [utiliza] INGREDIENTE
ALTER TABLE PRODUCTO_INGREDIENTE 
    ADD CONSTRAINT FK_PRODING_ING FOREIGN KEY 
    ( 
     id_ingrediente
    ) 
    REFERENCES INGREDIENTE 
    ( 
     id_ingrediente
    ) 
;

-- Doble lectura (Módulo 2: Catálogo y menú): PRODUCTO [se elabora con] PRODUCTO_INGREDIENTE | PRODUCTO_INGREDIENTE [compone a] PRODUCTO
ALTER TABLE PRODUCTO_INGREDIENTE 
    ADD CONSTRAINT FK_PRODING_PROD FOREIGN KEY 
    ( 
     id_producto
    ) 
    REFERENCES PRODUCTO 
    ( 
     id_producto
    ) 
;

-- Doble lectura (Módulo 2: Catálogo y menú): MARCA [ofrece] PRODUCTO | PRODUCTO [es ofrecido por] MARCA
ALTER TABLE PRODUCTO 
    ADD CONSTRAINT FK_PRODUCTO_MARCA FOREIGN KEY 
    ( 
     id_marca
    ) 
    REFERENCES MARCA 
    ( 
     id_marca
    ) 
;

-- Doble lectura (Módulo 4: Pagos, propinas y promociones): CATEGORIA [participa en] PROMOCION_CATEGORIA | PROMOCION_CATEGORIA [incluye] CATEGORIA
ALTER TABLE PROMOCION_CATEGORIA 
    ADD CONSTRAINT FK_PROMCAT_CAT FOREIGN KEY 
    ( 
     id_categoria
    ) 
    REFERENCES CATEGORIA 
    ( 
     id_categoria
    ) 
;

-- Doble lectura (Módulo 4: Pagos, propinas y promociones): PROMOCION [aplica a] PROMOCION_CATEGORIA | PROMOCION_CATEGORIA [es beneficiada por] PROMOCION
ALTER TABLE PROMOCION_CATEGORIA 
    ADD CONSTRAINT FK_PROMCAT_PROM FOREIGN KEY 
    ( 
     id_promocion
    ) 
    REFERENCES PROMOCION 
    ( 
     id_promocion
    ) 
;

-- Doble lectura (Módulo 4: Pagos, propinas y promociones): MARCA [participa en] PROMOCION_MARCA | PROMOCION_MARCA [incluye] MARCA
ALTER TABLE PROMOCION_MARCA 
    ADD CONSTRAINT FK_PROMMARCA_MARCA FOREIGN KEY 
    ( 
     id_marca
    ) 
    REFERENCES MARCA 
    ( 
     id_marca
    ) 
;

-- Doble lectura (Módulo 4: Pagos, propinas y promociones): PROMOCION [aplica a] PROMOCION_MARCA | PROMOCION_MARCA [es beneficiada por] PROMOCION
ALTER TABLE PROMOCION_MARCA 
    ADD CONSTRAINT FK_PROMMARCA_PROM FOREIGN KEY 
    ( 
     id_promocion
    ) 
    REFERENCES PROMOCION 
    ( 
     id_promocion
    ) 
;

-- Doble lectura (Módulo 4: Pagos, propinas y promociones): PRODUCTO [participa en] PROMOCION_PRODUCTO | PROMOCION_PRODUCTO [incluye] PRODUCTO
ALTER TABLE PROMOCION_PRODUCTO 
    ADD CONSTRAINT FK_PROMPROD_PROD FOREIGN KEY 
    ( 
     id_producto
    ) 
    REFERENCES PRODUCTO 
    ( 
     id_producto
    ) 
;

-- Doble lectura (Módulo 4: Pagos, propinas y promociones): PROMOCION [aplica a] PROMOCION_PRODUCTO | PROMOCION_PRODUCTO [es beneficiado por] PROMOCION
ALTER TABLE PROMOCION_PRODUCTO 
    ADD CONSTRAINT FK_PROMPROD_PROM FOREIGN KEY 
    ( 
     id_promocion
    ) 
    REFERENCES PROMOCION 
    ( 
     id_promocion
    ) 
;

-- Doble lectura (Módulo 4: Pagos, propinas y promociones): PEDIDO [recibe / genera] PROPINA | PROPINA [proviene de] PEDIDO
ALTER TABLE PROPINA 
    ADD CONSTRAINT FK_PROPINA_PEDIDO FOREIGN KEY 
    ( 
     id_pedido
    ) 
    REFERENCES PEDIDO 
    ( 
     id_pedido
    ) 
;

-- Doble lectura (Módulo 4: Pagos, propinas y promociones): REPARTIDOR [es beneficiario de] PROPINA | PROPINA [es otorgada a] REPARTIDOR
ALTER TABLE PROPINA 
    ADD CONSTRAINT FK_PROPINA_REPART FOREIGN KEY 
    ( 
     id_repartidor
    ) 
    REFERENCES REPARTIDOR 
    ( 
     id_usuario
    ) 
;

-- Doble lectura (Módulo 1: Usuarios, direcciones, restaurantes y horarios): USUARIO [puede ser un] REPARTIDOR | REPARTIDOR [es un] USUARIO
ALTER TABLE REPARTIDOR 
    ADD CONSTRAINT FK_REPARTIDOR_USUARIO FOREIGN KEY 
    ( 
     id_usuario
    ) 
    REFERENCES USUARIO 
    ( 
     id_usuario
    ) 
;

-- Doble lectura (Módulo 5: Reseñas y soporte): PEDIDO [origina] RESENA_PRODUCTO | RESENA_PRODUCTO [se origina en] PEDIDO
ALTER TABLE RESENA_PRODUCTO 
    ADD CONSTRAINT FK_RESPROD_PEDIDO FOREIGN KEY 
    ( 
     id_pedido
    ) 
    REFERENCES PEDIDO 
    ( 
     id_pedido
    ) 
;

-- Doble lectura (Módulo 5: Reseñas y soporte): PRODUCTO [recibe] RESENA_PRODUCTO | RESENA_PRODUCTO [evalúa a] PRODUCTO
ALTER TABLE RESENA_PRODUCTO 
    ADD CONSTRAINT FK_RESPROD_PRODUCTO FOREIGN KEY 
    ( 
     id_producto
    ) 
    REFERENCES PRODUCTO 
    ( 
     id_producto
    ) 
;

-- Doble lectura (Módulo 5: Reseñas y soporte): PEDIDO [origina] RESENA_REPARTIDOR | RESENA_REPARTIDOR [se origina en] PEDIDO
ALTER TABLE RESENA_REPARTIDOR 
    ADD CONSTRAINT FK_RESREP_PEDIDO FOREIGN KEY 
    ( 
     id_pedido
    ) 
    REFERENCES PEDIDO 
    ( 
     id_pedido
    ) 
;

-- Doble lectura (Módulo 5: Reseñas y soporte): REPARTIDOR [recibe] RESENA_REPARTIDOR | RESENA_REPARTIDOR [evalúa a] REPARTIDOR
ALTER TABLE RESENA_REPARTIDOR 
    ADD CONSTRAINT FK_RESREP_REPART FOREIGN KEY 
    ( 
     id_repartidor
    ) 
    REFERENCES REPARTIDOR 
    ( 
     id_usuario
    ) 
;

-- Doble lectura (Módulo 5: Reseñas y soporte): PEDIDO [origina] RESENA_SUCURSAL | RESENA_SUCURSAL [se origina en] PEDIDO
ALTER TABLE RESENA_SUCURSAL 
    ADD CONSTRAINT FK_RESSUC_PEDIDO FOREIGN KEY 
    ( 
     id_pedido
    ) 
    REFERENCES PEDIDO 
    ( 
     id_pedido
    ) 
;

-- Doble lectura (Módulo 5: Reseñas y soporte): SUCURSAL [recibe] RESENA_SUCURSAL | RESENA_SUCURSAL [evalúa a] SUCURSAL
ALTER TABLE RESENA_SUCURSAL 
    ADD CONSTRAINT FK_RESSUC_SUCURSAL FOREIGN KEY 
    ( 
     id_sucursal
    ) 
    REFERENCES SUCURSAL 
    ( 
     id_sucursal
    ) 
;

-- Doble lectura (Módulo 2: Catálogo y menú): PRODUCTO [se vende en] SUCURSAL_PRODUCTO | SUCURSAL_PRODUCTO [oferta] PRODUCTO
ALTER TABLE SUCURSAL_PRODUCTO 
    ADD CONSTRAINT FK_SUCPROD_PROD FOREIGN KEY 
    ( 
     id_producto
    ) 
    REFERENCES PRODUCTO 
    ( 
     id_producto
    ) 
;

-- Doble lectura (Módulo 2: Catálogo y menú): SUCURSAL [vende] SUCURSAL_PRODUCTO | SUCURSAL_PRODUCTO [es vendido por] SUCURSAL
ALTER TABLE SUCURSAL_PRODUCTO 
    ADD CONSTRAINT FK_SUCPROD_SUC FOREIGN KEY 
    ( 
     id_sucursal
    ) 
    REFERENCES SUCURSAL 
    ( 
     id_sucursal
    ) 
;

-- Doble lectura (Módulo 1: Usuarios, direcciones, restaurantes y horarios): ADMINISTRADOR [es responsable de] SUCURSAL | SUCURSAL [está a cargo de] ADMINISTRADOR
ALTER TABLE SUCURSAL 
    ADD CONSTRAINT FK_SUCURSAL_ADMIN FOREIGN KEY 
    ( 
     id_admin_responsable
    ) 
    REFERENCES ADMINISTRADOR 
    ( 
     id_usuario
    ) 
;

-- Doble lectura (Módulo 1: Usuarios, direcciones, restaurantes y horarios): MARCA [tiene] SUCURSAL | SUCURSAL [pertenece a] MARCA
ALTER TABLE SUCURSAL 
    ADD CONSTRAINT FK_SUCURSAL_MARCA FOREIGN KEY 
    ( 
     id_marca
    ) 
    REFERENCES MARCA 
    ( 
     id_marca
    ) 
;

-- Doble lectura (Módulo 5: Reseñas y soporte): ADMINISTRADOR [atiende] TICKET_SOPORTE | TICKET_SOPORTE [es atendido por] ADMINISTRADOR
ALTER TABLE TICKET_SOPORTE 
    ADD CONSTRAINT FK_TICKET_ADMIN FOREIGN KEY 
    ( 
     id_admin_atiende
    ) 
    REFERENCES ADMINISTRADOR 
    ( 
     id_usuario
    ) 
;

-- Doble lectura (Módulo 5: Reseñas y soporte): PEDIDO [es motivo de] TICKET_SOPORTE | TICKET_SOPORTE [se abre por] PEDIDO
ALTER TABLE TICKET_SOPORTE 
    ADD CONSTRAINT FK_TICKET_PEDIDO FOREIGN KEY 
    ( 
     id_pedido
    ) 
    REFERENCES PEDIDO 
    ( 
     id_pedido
    ) 
;

-- Doble lectura (Módulo 3: Pedidos, entregas y vehículos): SUCURSAL [dispone de / administra] VEHICULO | VEHICULO [pertenece a] SUCURSAL
ALTER TABLE VEHICULO 
    ADD CONSTRAINT FK_VEHICULO_SUCURSAL FOREIGN KEY 
    ( 
     id_sucursal
    ) 
    REFERENCES SUCURSAL 
    ( 
     id_sucursal
    ) 
;



-- Informe de Resumen de Oracle SQL Developer Data Modeler: 
-- 
-- CREATE TABLE                            34
-- CREATE INDEX                             0
-- ALTER TABLE                             89
-- CREATE VIEW                              0
-- ALTER VIEW                               0
-- CREATE PACKAGE                           0
-- CREATE PACKAGE BODY                      0
-- CREATE PROCEDURE                         0
-- CREATE FUNCTION                          0
-- CREATE TRIGGER                           0
-- ALTER TRIGGER                            0
-- CREATE COLLECTION TYPE                   0
-- CREATE STRUCTURED TYPE                   0
-- CREATE STRUCTURED TYPE BODY              0
-- CREATE CLUSTER                           0
-- CREATE CONTEXT                           0
-- CREATE DATABASE                          0
-- CREATE DIMENSION                         0
-- CREATE DIRECTORY                         0
-- CREATE DISK GROUP                        0
-- CREATE ROLE                              0
-- CREATE ROLLBACK SEGMENT                  0
-- CREATE SEQUENCE                          0
-- CREATE MATERIALIZED VIEW                 0
-- CREATE MATERIALIZED VIEW LOG             0
-- CREATE SYNONYM                           0
-- CREATE TABLESPACE                        0
-- CREATE USER                              0
-- 
-- DROP TABLESPACE                          0
-- DROP DATABASE                            0
-- 
-- REDACTION POLICY                         0
-- 
-- ORDS DROP SCHEMA                         0
-- ORDS ENABLE SCHEMA                       0
-- ORDS ENABLE OBJECT                       0
-- 
-- ERRORS                                   0
-- WARNINGS                                 0
