-- ============================================================================
-- Archivo: 02_views.sql
-- Proyecto: Sistema de Pedidos y Entregas a Domicilio (Domigo / proyDB)
-- Motor: Oracle Database 21c / Oracle APEX SQL Workshop
-- ============================================================================
-- Descripción:
--   8 vistas listas para Interactive Reports, Cards y gráficas (JET Charts)
--   en Oracle APEX App Builder:
--     1. VW_RESUMEN_PEDIDOS          — Seguimiento integral de pedidos
--     2. VW_MENU_SUCURSAL            — Menú, precios, stock y alérgenos por sucursal
--     3. VW_DESEMPENO_REPARTIDORES   — KPIs logísticos, tiempos y propinas
--     4. VW_RESENAS_CONSOLIDADAS     — Detalle unificado de los 3 tipos de reseña
--     5. VW_RESENAS_PROMEDIO_ENTIDAD — Promedios de calificación para gráficas
--     6. VW_SOPORTE_ESCALAMIENTOS    — Tickets de soporte y trazabilidad de escalamientos
--     7. VW_PROMOCIONES_ACTIVIDAD    — Vigencia, usos y monto descontado de promociones
--     8. VW_KPI_EJECUTIVO            — Indicadores globales para tarjetas del Dashboard
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 1. VW_RESUMEN_PEDIDOS
-- ----------------------------------------------------------------------------
CREATE OR REPLACE VIEW VW_RESUMEN_PEDIDOS AS
SELECT
    pe.id_pedido,
    pe.fecha_hora,
    pe.tipo                                         AS modalidad,
    NVL(he.estado_actual, 'Sin estado')             AS estado_actual,
    he.fecha_ultimo_estado,
    pe.id_cliente,
    u_cli.nombre_completo                           AS cliente,
    u_cli.correo                                    AS correo_cliente,
    m.id_marca,
    m.nombre                                        AS marca,
    s.id_sucursal,
    s.ciudad                                        AS ciudad_sucursal,
    d.alias                                         AS alias_direccion,
    d.calle                                         AS direccion_entrega,
    NVL(det.num_lineas, 0)                          AS num_lineas,
    NVL(det.total_unidades, 0)                      AS total_unidades,
    NVL(det.subtotal_productos, 0)                  AS subtotal_productos,
    NVL(pe.costo_envio, 0)                          AS costo_envio,
    NVL(prom.total_descuento, 0)                    AS total_descuento,
    NVL(pe.total, 0)                                AS total_pedido,
    NVL(pag.monto_aprobado, 0)                      AS monto_pagado_aprobado,
    e.id_repartidor,
    NVL(u_rep.nombre_completo, 'Sin asignar')       AS repartidor,
    e.distancia_km
FROM PEDIDO pe
JOIN USUARIO u_cli
    ON u_cli.id_usuario = pe.id_cliente
JOIN SUCURSAL s
    ON s.id_sucursal = pe.id_sucursal
JOIN MARCA m
    ON m.id_marca = s.id_marca
JOIN DIRECCION d
    ON d.id_direccion = pe.id_direccion
LEFT JOIN (
    SELECT
        id_pedido,
        MAX(estado) KEEP (DENSE_RANK LAST ORDER BY fecha_hora) AS estado_actual,
        MAX(fecha_hora)                                        AS fecha_ultimo_estado
    FROM HISTORIAL_ESTADO
    GROUP BY id_pedido
) he
    ON he.id_pedido = pe.id_pedido
LEFT JOIN (
    SELECT
        id_pedido,
        COUNT(*)                                    AS num_lineas,
        SUM(NVL(cantidad, 0))                       AS total_unidades,
        SUM(NVL(cantidad, 0) * NVL(precio_unitario, 0)) AS subtotal_productos
    FROM DETALLE_PEDIDO
    GROUP BY id_pedido
) det
    ON det.id_pedido = pe.id_pedido
LEFT JOIN (
    SELECT
        id_pedido,
        SUM(NVL(monto_descontado, 0))               AS total_descuento
    FROM PEDIDO_PROMOCION
    GROUP BY id_pedido
) prom
    ON prom.id_pedido = pe.id_pedido
LEFT JOIN (
    SELECT
        id_pedido,
        SUM(CASE WHEN estado = 'Aprobado' THEN NVL(monto, 0) ELSE 0 END) AS monto_aprobado
    FROM PAGO
    GROUP BY id_pedido
) pag
    ON pag.id_pedido = pe.id_pedido
LEFT JOIN ENTREGA e
    ON e.id_pedido = pe.id_pedido
LEFT JOIN USUARIO u_rep
    ON u_rep.id_usuario = e.id_repartidor;

-- ----------------------------------------------------------------------------
-- 2. VW_MENU_SUCURSAL
-- ----------------------------------------------------------------------------
CREATE OR REPLACE VIEW VW_MENU_SUCURSAL AS
SELECT
    s.id_sucursal,
    m.id_marca,
    m.nombre                                        AS marca,
    m.tipo_cocina,
    s.ciudad,
    s.direccion                                     AS direccion_sucursal,
    p.id_producto,
    p.nombre                                        AS producto,
    p.descripcion,
    NVL(cat.categorias, 'Sin categoría')            AS categorias,
    p.precio_base,
    sp.precio_sucursal,
    (sp.precio_sucursal - p.precio_base)            AS diferencia_precio,
    sp.stock,
    sp.disponible,
    CASE
        WHEN sp.disponible = 1 AND NVL(sp.stock, 0) > 10 THEN 'Disponible'
        WHEN sp.disponible = 1 AND NVL(sp.stock, 0) > 0  THEN 'Stock bajo'
        ELSE 'No disponible'
    END                                             AS estado_catalogo,
    CASE WHEN al.alergenos IS NOT NULL THEN 'Sí' ELSE 'No' END AS contiene_alergenos,
    NVL(al.alergenos, 'Ninguno')                    AS alergenos
FROM SUCURSAL_PRODUCTO sp
JOIN SUCURSAL s
    ON s.id_sucursal = sp.id_sucursal
JOIN MARCA m
    ON m.id_marca = s.id_marca
JOIN PRODUCTO p
    ON p.id_producto = sp.id_producto
LEFT JOIN (
    SELECT
        pc.id_producto,
        LISTAGG(c.nombre, ', ') WITHIN GROUP (ORDER BY c.nombre) AS categorias
    FROM PRODUCTO_CATEGORIA pc
    JOIN CATEGORIA c
        ON c.id_categoria = pc.id_categoria
    GROUP BY pc.id_producto
) cat
    ON cat.id_producto = p.id_producto
LEFT JOIN (
    SELECT
        pi.id_producto,
        LISTAGG(i.nombre, ', ') WITHIN GROUP (ORDER BY i.nombre) AS alergenos
    FROM PRODUCTO_INGREDIENTE pi
    JOIN INGREDIENTE i
        ON i.id_ingrediente = pi.id_ingrediente
    WHERE i.es_alergeno = 1
    GROUP BY pi.id_producto
) al
    ON al.id_producto = p.id_producto;

-- ----------------------------------------------------------------------------
-- 3. VW_DESEMPENO_REPARTIDORES
-- ----------------------------------------------------------------------------
CREATE OR REPLACE VIEW VW_DESEMPENO_REPARTIDORES AS
SELECT
    r.id_usuario                                    AS id_repartidor,
    u.nombre_completo                               AS repartidor,
    u.telefono,
    r.num_licencia,
    r.estado                                        AS estado_operativo,
    NVL(veh.placa_actual, 'Sin vehículo activo')    AS placa_vehiculo_actual,
    NVL(ent.total_entregas, 0)                      AS total_entregas,
    NVL(ent.entregas_completadas, 0)                AS entregas_completadas,
    NVL(ent.distancia_total_km, 0)                  AS distancia_total_km,
    ent.promedio_minutos_entrega,
    NVL(prop.num_propinas, 0)                       AS num_propinas,
    NVL(prop.total_propinas, 0)                     AS total_propinas,
    NVL(prop.propina_promedio, 0)                   AS propina_promedio,
    NVL(res.num_resenas, 0)                         AS num_resenas,
    NVL(r.calificacion_prom, 0)                     AS calificacion_prom
FROM REPARTIDOR r
JOIN USUARIO u
    ON u.id_usuario = r.id_usuario
LEFT JOIN (
    SELECT
        id_repartidor,
        COUNT(*)                                    AS total_entregas,
        COUNT(hora_llegada)                         AS entregas_completadas,
        ROUND(SUM(NVL(distancia_km, 0)), 2)         AS distancia_total_km,
        ROUND(AVG(
            CASE
                WHEN hora_salida IS NOT NULL AND hora_llegada IS NOT NULL THEN
                    EXTRACT(DAY    FROM (hora_llegada - hora_salida)) * 1440 +
                    EXTRACT(HOUR   FROM (hora_llegada - hora_salida)) * 60 +
                    EXTRACT(MINUTE FROM (hora_llegada - hora_salida)) +
                    EXTRACT(SECOND FROM (hora_llegada - hora_salida)) / 60
            END
        ), 2)                                       AS promedio_minutos_entrega
    FROM ENTREGA
    GROUP BY id_repartidor
) ent
    ON ent.id_repartidor = r.id_usuario
LEFT JOIN (
    SELECT
        id_repartidor,
        COUNT(*)                                    AS num_propinas,
        SUM(NVL(monto, 0))                          AS total_propinas,
        ROUND(AVG(NVL(monto, 0)), 2)                AS propina_promedio
    FROM PROPINA
    GROUP BY id_repartidor
) prop
    ON prop.id_repartidor = r.id_usuario
LEFT JOIN (
    SELECT
        id_repartidor,
        COUNT(*)                                    AS num_resenas
    FROM RESENA_REPARTIDOR
    GROUP BY id_repartidor
) res
    ON res.id_repartidor = r.id_usuario
LEFT JOIN (
    SELECT
        av.id_repartidor,
        MAX(v.placa) KEEP (DENSE_RANK LAST ORDER BY av.fecha_inicio) AS placa_actual
    FROM ASIGNACION_VEHICULO av
    JOIN VEHICULO v
        ON v.id_vehiculo = av.id_vehiculo
    WHERE av.fecha_fin IS NULL
    GROUP BY av.id_repartidor
) veh
    ON veh.id_repartidor = r.id_usuario;

-- ----------------------------------------------------------------------------
-- 4. VW_RESENAS_CONSOLIDADAS
-- ----------------------------------------------------------------------------
CREATE OR REPLACE VIEW VW_RESENAS_CONSOLIDADAS AS
SELECT
    'Producto'          AS tipo_resena,
    rp.id_resena,
    rp.id_pedido,
    rp.id_producto      AS id_entidad,
    p.nombre            AS nombre_entidad,
    u.nombre_completo   AS cliente,
    rp.calificacion,
    rp.comentario,
    pe.fecha_hora       AS fecha_pedido
FROM RESENA_PRODUCTO rp
JOIN PRODUCTO p
    ON p.id_producto = rp.id_producto
JOIN PEDIDO pe
    ON pe.id_pedido = rp.id_pedido
JOIN USUARIO u
    ON u.id_usuario = pe.id_cliente
UNION ALL
SELECT
    'Repartidor'        AS tipo_resena,
    rr.id_resena,
    rr.id_pedido,
    rr.id_repartidor    AS id_entidad,
    ur.nombre_completo  AS nombre_entidad,
    uc.nombre_completo  AS cliente,
    rr.calificacion,
    rr.comentario,
    pe.fecha_hora       AS fecha_pedido
FROM RESENA_REPARTIDOR rr
JOIN USUARIO ur
    ON ur.id_usuario = rr.id_repartidor
JOIN PEDIDO pe
    ON pe.id_pedido = rr.id_pedido
JOIN USUARIO uc
    ON uc.id_usuario = pe.id_cliente
UNION ALL
SELECT
    'Sucursal'                      AS tipo_resena,
    rs.id_resena,
    rs.id_pedido,
    rs.id_sucursal                  AS id_entidad,
    m.nombre || ' - ' || s.ciudad   AS nombre_entidad,
    uc.nombre_completo              AS cliente,
    rs.calificacion,
    rs.comentario,
    pe.fecha_hora                   AS fecha_pedido
FROM RESENA_SUCURSAL rs
JOIN SUCURSAL s
    ON s.id_sucursal = rs.id_sucursal
JOIN MARCA m
    ON m.id_marca = s.id_marca
JOIN PEDIDO pe
    ON pe.id_pedido = rs.id_pedido
JOIN USUARIO uc
    ON uc.id_usuario = pe.id_cliente;

-- ----------------------------------------------------------------------------
-- 5. VW_RESENAS_PROMEDIO_ENTIDAD
-- ----------------------------------------------------------------------------
CREATE OR REPLACE VIEW VW_RESENAS_PROMEDIO_ENTIDAD AS
SELECT
    tipo_resena,
    id_entidad,
    nombre_entidad,
    COUNT(*)                        AS total_resenas,
    ROUND(AVG(calificacion), 2)     AS calificacion_promedio,
    MIN(calificacion)               AS calificacion_minima,
    MAX(calificacion)               AS calificacion_maxima
FROM VW_RESENAS_CONSOLIDADAS
GROUP BY
    tipo_resena, id_entidad, nombre_entidad;

-- ----------------------------------------------------------------------------
-- 6. VW_SOPORTE_ESCALAMIENTOS
-- ----------------------------------------------------------------------------
CREATE OR REPLACE VIEW VW_SOPORTE_ESCALAMIENTOS AS
SELECT
    t.id_ticket,
    t.id_pedido,
    u_cli.nombre_completo                               AS cliente,
    m.nombre                                            AS marca,
    s.ciudad                                            AS ciudad_sucursal,
    t.asunto,
    t.estado                                            AS estado_ticket,
    t.fecha_apertura,
    t.id_admin_atiende,
    NVL(u_adm.nombre_completo, 'Sin asignar')           AS admin_atiende,
    NVL(esc.total_escalamientos, 0)                     AS total_escalamientos,
    esc.fecha_ultimo_escalamiento,
    NVL(u_dest.nombre_completo, 'No escalado')          AS ultimo_admin_destino,
    esc.ultimo_motivo
FROM TICKET_SOPORTE t
JOIN PEDIDO pe
    ON pe.id_pedido = t.id_pedido
JOIN USUARIO u_cli
    ON u_cli.id_usuario = pe.id_cliente
JOIN SUCURSAL s
    ON s.id_sucursal = pe.id_sucursal
JOIN MARCA m
    ON m.id_marca = s.id_marca
LEFT JOIN USUARIO u_adm
    ON u_adm.id_usuario = t.id_admin_atiende
LEFT JOIN (
    SELECT
        id_ticket,
        COUNT(*)                                                                  AS total_escalamientos,
        MAX(fecha)                                                                AS fecha_ultimo_escalamiento,
        MAX(id_admin_destino) KEEP (DENSE_RANK LAST ORDER BY fecha, id_escalamiento) AS id_ultimo_admin_destino,
        MAX(motivo)           KEEP (DENSE_RANK LAST ORDER BY fecha, id_escalamiento) AS ultimo_motivo
    FROM ESCALAMIENTO
    GROUP BY id_ticket
) esc
    ON esc.id_ticket = t.id_ticket
LEFT JOIN USUARIO u_dest
    ON u_dest.id_usuario = esc.id_ultimo_admin_destino;

-- ----------------------------------------------------------------------------
-- 7. VW_PROMOCIONES_ACTIVIDAD
-- ----------------------------------------------------------------------------
CREATE OR REPLACE VIEW VW_PROMOCIONES_ACTIVIDAD AS
SELECT
    pr.id_promocion,
    pr.codigo,
    pr.tipo_descuento,
    pr.valor_descuento,
    pr.vigencia_inicio,
    pr.vigencia_fin,
    CASE
        WHEN pr.vigencia_inicio IS NOT NULL AND TRUNC(SYSDATE) < pr.vigencia_inicio THEN 'Programada'
        WHEN pr.vigencia_fin    IS NOT NULL AND TRUNC(SYSDATE) > pr.vigencia_fin    THEN 'Vencida'
        ELSE 'Vigente'
    END                                             AS estado_vigencia,
    NVL(usos.veces_aplicada, 0)                     AS veces_aplicada,
    NVL(usos.total_descontado, 0)                   AS total_descontado,
    NVL(pm.num_marcas, 0)                           AS marcas_incluidas,
    NVL(pc.num_categorias, 0)                       AS categorias_incluidas,
    NVL(pp.num_productos, 0)                        AS productos_incluidos
FROM PROMOCION pr
LEFT JOIN (
    SELECT
        id_promocion,
        COUNT(*)                        AS veces_aplicada,
        SUM(NVL(monto_descontado, 0))   AS total_descontado
    FROM PEDIDO_PROMOCION
    GROUP BY id_promocion
) usos
    ON usos.id_promocion = pr.id_promocion
LEFT JOIN (
    SELECT id_promocion, COUNT(*) AS num_marcas
    FROM PROMOCION_MARCA
    GROUP BY id_promocion
) pm
    ON pm.id_promocion = pr.id_promocion
LEFT JOIN (
    SELECT id_promocion, COUNT(*) AS num_categorias
    FROM PROMOCION_CATEGORIA
    GROUP BY id_promocion
) pc
    ON pc.id_promocion = pr.id_promocion
LEFT JOIN (
    SELECT id_promocion, COUNT(*) AS num_productos
    FROM PROMOCION_PRODUCTO
    GROUP BY id_promocion
) pp
    ON pp.id_promocion = pr.id_promocion;

-- ----------------------------------------------------------------------------
-- 8. VW_KPI_EJECUTIVO (1 fila — ideal para Cards / KPIs del Dashboard APEX)
-- ----------------------------------------------------------------------------
CREATE OR REPLACE VIEW VW_KPI_EJECUTIVO AS
SELECT
    (SELECT COUNT(*) FROM PEDIDO)                                                AS total_pedidos,
    (SELECT NVL(SUM(monto), 0) FROM PAGO WHERE estado = 'Aprobado')              AS ingresos_aprobados,
    (SELECT ROUND(NVL(AVG(total), 0), 2) FROM PEDIDO)                            AS ticket_promedio,
    (SELECT COUNT(*) FROM CLIENTE)                                               AS total_clientes,
    (SELECT COUNT(*) FROM REPARTIDOR WHERE estado = 'Disponible')                AS repartidores_disponibles,
    (SELECT COUNT(*) FROM TICKET_SOPORTE WHERE estado IN ('Abierto', 'En proceso')) AS tickets_activos,
    (SELECT NVL(SUM(monto), 0) FROM PROPINA)                                     AS total_propinas,
    (SELECT ROUND(NVL(AVG(calificacion), 0), 2) FROM VW_RESENAS_CONSOLIDADAS)    AS calificacion_global
FROM DUAL;
