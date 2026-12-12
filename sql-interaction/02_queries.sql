-- ============================================================================
-- Archivo: 02_queries.sql
-- Proyecto: Sistema de Pedidos y Entregas a Domicilio (Domigo / proyDB)
-- Motor: Oracle Database 21c / Oracle APEX SQL Workshop
-- ============================================================================
-- Descripción:
--   18 consultas analíticas y operativas que cubren los 5 módulos del esquema
--   (JOIN, GROUP BY, HAVING, subconsultas, CTEs, agregaciones, LISTAGG y
--   manejo de intervalos TIMESTAMP), además de ejemplos comentados de UPDATE
--   y DELETE seguros al final del archivo.
-- ============================================================================

-- ============================================================================
-- MÓDULO 1: USUARIOS Y SUCURSALES
-- ============================================================================

-- Q01. Jerarquía de administradores (relación recursiva) y sucursales a cargo
SELECT
    a.id_usuario                                         AS id_admin,
    u.nombre_completo                                    AS administrador,
    a.nivel_acceso,
    NVL(usup.nombre_completo, 'Sin supervisor (Raíz)')   AS supervisor,
    COUNT(s.id_sucursal)                                 AS sucursales_a_cargo
FROM ADMINISTRADOR a
JOIN USUARIO u
    ON u.id_usuario = a.id_usuario
LEFT JOIN ADMINISTRADOR asup
    ON asup.id_usuario = a.id_supervisa
LEFT JOIN USUARIO usup
    ON usup.id_usuario = asup.id_usuario
LEFT JOIN SUCURSAL s
    ON s.id_admin_responsable = a.id_usuario
GROUP BY
    a.id_usuario, u.nombre_completo, a.nivel_acceso, usup.nombre_completo
ORDER BY
    a.id_usuario;

-- Q02. Perfil completo de clientes: saldo a favor, puntos y número de direcciones
SELECT
    c.id_usuario                        AS id_cliente,
    u.nombre_completo                   AS cliente,
    u.correo,
    c.puntos_fidelidad,
    cp.saldo_favor,
    cp.metodo_predeterminado,
    COUNT(d.id_direccion)               AS total_direcciones
FROM CLIENTE c
JOIN USUARIO u
    ON u.id_usuario = c.id_usuario
LEFT JOIN CUENTA_PAGO cp
    ON cp.id_cliente = c.id_usuario
LEFT JOIN DIRECCION d
    ON d.id_cliente = c.id_usuario
GROUP BY
    c.id_usuario, u.nombre_completo, u.correo,
    c.puntos_fidelidad, cp.saldo_favor, cp.metodo_predeterminado
ORDER BY
    c.puntos_fidelidad DESC;

-- Q03. Horarios de atención por marca y sucursal ordenados por día de la semana
SELECT
    m.nombre            AS marca,
    m.tipo_cocina,
    s.id_sucursal,
    s.ciudad,
    h.dia_semana,
    h.hora_apertura,
    h.hora_cierre
FROM HORARIO h
JOIN SUCURSAL s
    ON s.id_sucursal = h.id_sucursal
JOIN MARCA m
    ON m.id_marca = s.id_marca
ORDER BY
    m.nombre,
    s.id_sucursal,
    CASE h.dia_semana
        WHEN 'Lunes'     THEN 1
        WHEN 'Martes'    THEN 2
        WHEN 'Miércoles' THEN 3
        WHEN 'Jueves'    THEN 4
        WHEN 'Viernes'   THEN 5
        WHEN 'Sábado'    THEN 6
        WHEN 'Domingo'   THEN 7
        ELSE 8
    END;

-- ============================================================================
-- MÓDULO 2: CATÁLOGO Y MENÚ
-- ============================================================================

-- Q04. Menú activo por sucursal comparando precio local vs. precio base de la marca
SELECT
    m.nombre                                     AS marca,
    s.id_sucursal,
    s.ciudad,
    p.nombre                                     AS producto,
    p.precio_base,
    sp.precio_sucursal,
    (sp.precio_sucursal - p.precio_base)         AS variacion_precio,
    sp.stock
FROM SUCURSAL_PRODUCTO sp
JOIN SUCURSAL s
    ON s.id_sucursal = sp.id_sucursal
JOIN MARCA m
    ON m.id_marca = s.id_marca
JOIN PRODUCTO p
    ON p.id_producto = sp.id_producto
WHERE sp.disponible = 1
  AND sp.stock > 0
ORDER BY
    m.nombre, s.id_sucursal, p.nombre;

-- Q05. Productos que contienen alérgenos con lista concatenada de alérgenos (LISTAGG)
SELECT
    p.id_producto,
    m.nombre                                                                AS marca,
    p.nombre                                                                AS producto,
    COUNT(i.id_ingrediente)                                                 AS num_alergenos,
    LISTAGG(i.nombre, ', ') WITHIN GROUP (ORDER BY i.nombre)                AS alergenos
FROM PRODUCTO p
JOIN MARCA m
    ON m.id_marca = p.id_marca
JOIN PRODUCTO_INGREDIENTE pi
    ON pi.id_producto = p.id_producto
JOIN INGREDIENTE i
    ON i.id_ingrediente = pi.id_ingrediente
WHERE i.es_alergeno = 1
GROUP BY
    p.id_producto, m.nombre, p.nombre
HAVING
    COUNT(i.id_ingrediente) >= 1
ORDER BY
    num_alergenos DESC, p.nombre;

-- Q06. Jerarquía de categorías y subcategorías con conteo de productos clasificados
SELECT
    c.id_categoria,
    c.nombre                                     AS categoria,
    NVL(cp.nombre, 'Categoría raíz')             AS categoria_padre,
    COUNT(pc.id_producto)                        AS productos_asociados
FROM CATEGORIA c
LEFT JOIN CATEGORIA cp
    ON cp.id_categoria = c.id_categoria_padre
LEFT JOIN PRODUCTO_CATEGORIA pc
    ON pc.id_categoria = c.id_categoria
GROUP BY
    c.id_categoria, c.nombre, cp.nombre
HAVING
    COUNT(pc.id_producto) >= 1
ORDER BY
    categoria_padre, productos_asociados DESC;

-- Q07. Alerta de inventario bajo (stock <= 10) o productos no disponibles por sucursal
SELECT
    m.nombre             AS marca,
    s.id_sucursal,
    s.ciudad,
    p.nombre             AS producto,
    sp.stock,
    CASE
        WHEN sp.disponible = 0 THEN 'No disponible'
        WHEN sp.stock = 0      THEN 'Agotado'
        ELSE 'Stock bajo'
    END                  AS alerta_inventario
FROM SUCURSAL_PRODUCTO sp
JOIN SUCURSAL s
    ON s.id_sucursal = sp.id_sucursal
JOIN MARCA m
    ON m.id_marca = s.id_marca
JOIN PRODUCTO p
    ON p.id_producto = sp.id_producto
WHERE sp.disponible = 0
   OR sp.stock <= 10
ORDER BY
    sp.disponible ASC, sp.stock ASC;

-- ============================================================================
-- MÓDULO 3: PEDIDOS Y ENTREGAS
-- ============================================================================

-- Q08. Resumen de pedidos con su último estado registrado en HISTORIAL_ESTADO
SELECT
    pe.id_pedido,
    pe.fecha_hora,
    u.nombre_completo    AS cliente,
    m.nombre             AS marca,
    s.ciudad             AS ciudad_sucursal,
    pe.tipo,
    (
        SELECT he.estado
        FROM HISTORIAL_ESTADO he
        WHERE he.id_pedido = pe.id_pedido
          AND he.fecha_hora = (
              SELECT MAX(he2.fecha_hora)
              FROM HISTORIAL_ESTADO he2
              WHERE he2.id_pedido = pe.id_pedido
          )
    )                    AS estado_actual,
    pe.costo_envio,
    pe.total
FROM PEDIDO pe
JOIN USUARIO u
    ON u.id_usuario = pe.id_cliente
JOIN SUCURSAL s
    ON s.id_sucursal = pe.id_sucursal
JOIN MARCA m
    ON m.id_marca = s.id_marca
ORDER BY
    pe.fecha_hora DESC;

-- Q09. Top productos más vendidos (unidades e ingresos) excluyendo pedidos cancelados
SELECT
    p.id_producto,
    m.nombre                                  AS marca,
    p.nombre                                  AS producto,
    SUM(dp.cantidad)                          AS unidades_vendidas,
    SUM(dp.cantidad * dp.precio_unitario)     AS ingresos_brutos,
    COUNT(DISTINCT dp.id_pedido)              AS pedidos_distintos
FROM DETALLE_PEDIDO dp
JOIN PRODUCTO p
    ON p.id_producto = dp.id_producto
JOIN MARCA m
    ON m.id_marca = p.id_marca
WHERE NOT EXISTS (
    SELECT 1
    FROM HISTORIAL_ESTADO he
    WHERE he.id_pedido = dp.id_pedido
      AND he.estado = 'Cancelado'
)
GROUP BY
    p.id_producto, m.nombre, p.nombre
HAVING
    SUM(dp.cantidad) >= 2
ORDER BY
    ingresos_brutos DESC, unidades_vendidas DESC;

-- Q10. Desempeño logístico por repartidor: entregas completadas, tiempo promedio (min) y km
SELECT
    r.id_usuario                                               AS id_repartidor,
    u.nombre_completo                                          AS repartidor,
    r.estado,
    r.calificacion_prom,
    COUNT(e.id_pedido)                                         AS entregas_completadas,
    ROUND(SUM(e.distancia_km), 2)                              AS distancia_total_km,
    ROUND(AVG(
        EXTRACT(DAY    FROM (e.hora_llegada - e.hora_salida)) * 1440 +
        EXTRACT(HOUR   FROM (e.hora_llegada - e.hora_salida)) * 60 +
        EXTRACT(MINUTE FROM (e.hora_llegada - e.hora_salida)) +
        EXTRACT(SECOND FROM (e.hora_llegada - e.hora_salida)) / 60
    ), 2)                                                      AS promedio_minutos
FROM REPARTIDOR r
JOIN USUARIO u
    ON u.id_usuario = r.id_usuario
JOIN ENTREGA e
    ON e.id_repartidor = r.id_usuario
WHERE e.hora_llegada IS NOT NULL
GROUP BY
    r.id_usuario, u.nombre_completo, r.estado, r.calificacion_prom
ORDER BY
    promedio_minutos ASC;

-- Q11. Asignaciones activas de vehículos por repartidor y sucursal base
SELECT
    u.nombre_completo    AS repartidor,
    r.estado             AS estado_repartidor,
    v.placa,
    v.capacidad          AS capacidad_kg,
    m.nombre             AS marca_base,
    s.ciudad,
    av.fecha_inicio
FROM ASIGNACION_VEHICULO av
JOIN REPARTIDOR r
    ON r.id_usuario = av.id_repartidor
JOIN USUARIO u
    ON u.id_usuario = r.id_usuario
JOIN VEHICULO v
    ON v.id_vehiculo = av.id_vehiculo
JOIN SUCURSAL s
    ON s.id_sucursal = v.id_sucursal
JOIN MARCA m
    ON m.id_marca = s.id_marca
WHERE av.fecha_fin IS NULL
  AND v.activo = 1
ORDER BY
    s.ciudad, u.nombre_completo;

-- ============================================================================
-- MÓDULO 4: PAGOS Y PROMOCIONES
-- ============================================================================

-- Q12. Recaudación aprobada por método de pago y participación porcentual
SELECT
    mp.id_metodo,
    mp.nombre                                                      AS metodo_pago,
    COUNT(pa.id_pago)                                              AS num_transacciones,
    SUM(pa.monto)                                                  AS monto_total,
    ROUND(
        SUM(pa.monto) * 100 /
        (SELECT SUM(p2.monto) FROM PAGO p2 WHERE p2.estado = 'Aprobado'),
        2
    )                                                              AS porcentaje_ingresos
FROM METODO_PAGO mp
JOIN PAGO pa
    ON pa.id_metodo = mp.id_metodo
WHERE pa.estado = 'Aprobado'
GROUP BY
    mp.id_metodo, mp.nombre
ORDER BY
    monto_total DESC;

-- Q13. Efectividad de promociones: usos registrados, total descontado y vigencia
SELECT
    pr.id_promocion,
    pr.codigo,
    pr.tipo_descuento,
    pr.valor_descuento,
    pr.vigencia_inicio,
    pr.vigencia_fin,
    COUNT(pp.id_pedido)               AS veces_aplicada,
    NVL(SUM(pp.monto_descontado), 0)  AS total_descontado
FROM PROMOCION pr
LEFT JOIN PEDIDO_PROMOCION pp
    ON pp.id_promocion = pr.id_promocion
GROUP BY
    pr.id_promocion, pr.codigo, pr.tipo_descuento,
    pr.valor_descuento, pr.vigencia_inicio, pr.vigencia_fin
ORDER BY
    total_descontado DESC, veces_aplicada DESC;

-- Q14. Propinas acumuladas y promedio por repartidor (con más de $25 acumulados)
SELECT
    u.nombre_completo           AS repartidor,
    COUNT(pr.id_propina)        AS num_propinas,
    SUM(pr.monto)               AS total_propinas,
    ROUND(AVG(pr.monto), 2)     AS propina_promedio,
    MAX(pr.monto)               AS propina_maxima
FROM PROPINA pr
JOIN REPARTIDOR r
    ON r.id_usuario = pr.id_repartidor
JOIN USUARIO u
    ON u.id_usuario = r.id_usuario
GROUP BY
    u.nombre_completo
HAVING
    SUM(pr.monto) > 25
ORDER BY
    total_propinas DESC;

-- Q15. Clientes cuyo gasto acumulado supera el promedio general de gasto por cliente
SELECT
    u.id_usuario                AS id_cliente,
    u.nombre_completo           AS cliente,
    COUNT(pe.id_pedido)         AS pedidos_validos,
    SUM(pe.total)               AS gasto_acumulado
FROM PEDIDO pe
JOIN USUARIO u
    ON u.id_usuario = pe.id_cliente
WHERE NOT EXISTS (
    SELECT 1
    FROM HISTORIAL_ESTADO he
    WHERE he.id_pedido = pe.id_pedido
      AND he.estado = 'Cancelado'
)
GROUP BY
    u.id_usuario, u.nombre_completo
HAVING
    SUM(pe.total) > (
        SELECT AVG(gasto_cli)
        FROM (
            SELECT pe2.id_cliente, SUM(pe2.total) AS gasto_cli
            FROM PEDIDO pe2
            WHERE NOT EXISTS (
                SELECT 1
                FROM HISTORIAL_ESTADO he2
                WHERE he2.id_pedido = pe2.id_pedido
                  AND he2.estado = 'Cancelado'
            )
            GROUP BY pe2.id_cliente
        )
    )
ORDER BY
    gasto_acumulado DESC;

-- ============================================================================
-- MÓDULO 5: RESEÑAS Y SOPORTE
-- ============================================================================

-- Q16. Calificación promedio por producto (solo productos con calificación >= 4.0)
SELECT
    p.id_producto,
    m.nombre                            AS marca,
    p.nombre                            AS producto,
    COUNT(rp.id_resena)                 AS total_resenas,
    ROUND(AVG(rp.calificacion), 2)      AS calificacion_promedio
FROM RESENA_PRODUCTO rp
JOIN PRODUCTO p
    ON p.id_producto = rp.id_producto
JOIN MARCA m
    ON m.id_marca = p.id_marca
GROUP BY
    p.id_producto, m.nombre, p.nombre
HAVING
    AVG(rp.calificacion) >= 4.0
ORDER BY
    calificacion_promedio DESC, total_resenas DESC;

-- Q17. Tickets de soporte con detalle de escalamientos y administradores involucrados
SELECT
    t.id_ticket,
    t.id_pedido,
    t.asunto,
    t.estado                                        AS estado_ticket,
    t.fecha_apertura,
    u_atiende.nombre_completo                       AS admin_atiende,
    e.id_escalamiento,
    e.fecha                                         AS fecha_escalamiento,
    NVL(u_dest.nombre_completo, 'Sin escalar')      AS admin_escalado,
    e.motivo                                        AS motivo_escalamiento
FROM TICKET_SOPORTE t
LEFT JOIN USUARIO u_atiende
    ON u_atiende.id_usuario = t.id_admin_atiende
LEFT JOIN ESCALAMIENTO e
    ON e.id_ticket = t.id_ticket
LEFT JOIN USUARIO u_dest
    ON u_dest.id_usuario = e.id_admin_destino
ORDER BY
    t.fecha_apertura DESC, e.fecha ASC;

-- Q18. Tablero de calidad por marca: ventas, calificación de sucursales y tasa de tickets
WITH pedidos_marca AS (
    SELECT
        s.id_marca,
        COUNT(pe.id_pedido) AS total_pedidos,
        SUM(pe.total)       AS monto_vendido
    FROM PEDIDO pe
    JOIN SUCURSAL s
        ON s.id_sucursal = pe.id_sucursal
    GROUP BY s.id_marca
),
resenas_marca AS (
    SELECT
        s.id_marca,
        COUNT(rs.id_resena)             AS num_resenas_sucursal,
        ROUND(AVG(rs.calificacion), 2)  AS calif_prom_sucursal
    FROM RESENA_SUCURSAL rs
    JOIN SUCURSAL s
        ON s.id_sucursal = rs.id_sucursal
    GROUP BY s.id_marca
),
tickets_marca AS (
    SELECT
        s.id_marca,
        COUNT(t.id_ticket) AS num_tickets
    FROM TICKET_SOPORTE t
    JOIN PEDIDO pe
        ON pe.id_pedido = t.id_pedido
    JOIN SUCURSAL s
        ON s.id_sucursal = pe.id_sucursal
    GROUP BY s.id_marca
)
SELECT
    m.id_marca,
    m.nombre                                                                AS marca,
    m.tipo_cocina,
    NVL(pm.total_pedidos, 0)                                                AS total_pedidos,
    NVL(pm.monto_vendido, 0)                                                AS ventas_totales,
    NVL(rm.calif_prom_sucursal, 0)                                          AS calif_prom_sucursal,
    NVL(tm.num_tickets, 0)                                                  AS tickets_soporte,
    CASE
        WHEN NVL(pm.total_pedidos, 0) = 0 THEN 0
        ELSE ROUND(NVL(tm.num_tickets, 0) * 100 / pm.total_pedidos, 2)
    END                                                                     AS pct_incidencias
FROM MARCA m
LEFT JOIN pedidos_marca pm ON pm.id_marca = m.id_marca
LEFT JOIN resenas_marca rm ON rm.id_marca = m.id_marca
LEFT JOIN tickets_marca tm ON tm.id_marca = m.id_marca
ORDER BY
    ventas_totales DESC;

-- ============================================================================
-- EJEMPLOS COMENTADOS DE UPDATE Y DELETE SEGUROS
-- (Siempre filtrar por llave primaria / condición específica y validar con
--  SELECT previo; usar SAVEPOINT / ROLLBACK en pruebas)
-- ============================================================================

/*
-- Ejemplo 1 (UPDATE seguro): Reabastecer inventario y reactivar producto agotado
SAVEPOINT sp_pruebas_dml;

UPDATE SUCURSAL_PRODUCTO
SET stock = 20,
    disponible = 1
WHERE id_sucursal = 2
  AND id_producto = 3;

-- Ejemplo 2 (UPDATE seguro): Actualizar estado de un ticket de soporte específico
UPDATE TICKET_SOPORTE
SET estado = 'En proceso',
    id_admin_atiende = 3
WHERE id_ticket = 4
  AND estado = 'Abierto';

-- Ejemplo 3 (UPDATE seguro): Cerrar la asignación vigente de un vehículo
UPDATE ASIGNACION_VEHICULO
SET fecha_fin = TO_DATE('2026-12-31', 'YYYY-MM-DD')
WHERE id_repartidor = 10
  AND id_vehiculo = 1
  AND fecha_inicio = TO_DATE('2026-07-01', 'YYYY-MM-DD')
  AND fecha_fin IS NULL;

-- Ejemplo 4 (DELETE seguro): Eliminar una reseña de prueba filtrando por PK
DELETE FROM RESENA_PRODUCTO
WHERE id_resena = 10
  AND id_pedido = 8;

-- Ejemplo 5 (DELETE seguro en tabla asociativa): Quitar una etiqueta de categoría
DELETE FROM PRODUCTO_CATEGORIA
WHERE id_producto = 16
  AND id_categoria = 6;

-- Revertir las pruebas para conservar intactos los datos semilla:
ROLLBACK TO sp_pruebas_dml;
*/
