-- ============================================================================
-- Archivo: 03_plsql_negocio.sql
-- Proyecto: Sistema de Pedidos y Entregas a Domicilio (Domigo / proyDB)
-- Motor: Oracle Database 21c / Oracle APEX SQL Workshop
-- ============================================================================
-- Descripción:
--   Lógica de negocio en PL/SQL lista para ejecutarse en Oracle APEX:
--   Funciones (3):
--     1. FN_CALCULAR_SUBTOTAL_PEDIDO   — Suma cantidad * precio_unitario
--     2. FN_VALIDAR_PROMOCION_VIGENTE  — Verifica fechas de vigencia (1/0)
--     3. FN_OBTENER_ESTADO_PEDIDO      — Devuelve el estado más reciente
--   Procedimientos (4):
--     4. PR_RECALCULAR_TOTAL_PEDIDO    — Actualiza PEDIDO.total
--     5. PR_REGISTRAR_ESTADO_PEDIDO    — Inserta transición en HISTORIAL_ESTADO
--     6. PR_APLICAR_PROMOCION_PEDIDO   — Valida cupón, calcula descuento y aplica
--     7. PR_ESCALAR_TICKET             — Registra ESCALAMIENTO y actualiza ticket
--   Triggers de negocio (7):
--     8. TRG_DETPED_NEGOCIO            — Compound trigger: num_linea, precio y total
--     9. TRG_PEDPROM_NEGOCIO           — Compound trigger: valida vigencia y total
--    10. TRG_PEDIDO_COSTO_ENVIO_BU     — Recalcula total si cambia costo_envio
--    11. TRG_PEDIDO_HISTORIAL_AI       — Registra 'Creado' al insertar PEDIDO
--    12. TRG_ENTREGA_NEGOCIO_BIU       — Valida hora_llegada >= hora_salida
--    13. TRG_ENTREGA_HISTORIAL_AIU     — Registra 'En camino' / 'Entregado'
--    14. TRG_RESREP_ACT_PROM           — Compound trigger: actualiza calificacion_prom
--
-- Nota de ejecución:
--   Ejecutar DESPUÉS de 01_inserts.sql para no duplicar registros históricos
--   en HISTORIAL_ESTADO durante la carga semilla. Todos los bloques terminan
--   con "/" en línea independiente para Oracle APEX SQL Scripts.
-- ============================================================================

-- ============================================================================
-- 1. FUNCIONES (3)
-- ============================================================================

-- 1.1 Calcula el subtotal de productos de un pedido
CREATE OR REPLACE FUNCTION FN_CALCULAR_SUBTOTAL_PEDIDO (
    p_id_pedido IN INTEGER
) RETURN NUMBER IS
    v_subtotal NUMBER(10,2);
BEGIN
    SELECT NVL(SUM(NVL(cantidad, 0) * NVL(precio_unitario, 0)), 0)
      INTO v_subtotal
      FROM DETALLE_PEDIDO
     WHERE id_pedido = p_id_pedido;

    RETURN v_subtotal;
END FN_CALCULAR_SUBTOTAL_PEDIDO;
/

-- 1.2 Valida si una promoción está vigente para una fecha dada (1 = Sí, 0 = No)
CREATE OR REPLACE FUNCTION FN_VALIDAR_PROMOCION_VIGENTE (
    p_id_promocion IN INTEGER,
    p_fecha        IN DATE DEFAULT SYSDATE
) RETURN NUMBER IS
    v_inicio DATE;
    v_fin    DATE;
    v_ref    DATE := TRUNC(NVL(p_fecha, SYSDATE));
BEGIN
    SELECT vigencia_inicio, vigencia_fin
      INTO v_inicio, v_fin
      FROM PROMOCION
     WHERE id_promocion = p_id_promocion;

    IF (v_inicio IS NOT NULL AND v_ref < TRUNC(v_inicio))
       OR (v_fin IS NOT NULL AND v_ref > TRUNC(v_fin)) THEN
        RETURN 0;
    END IF;

    RETURN 1;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN 0;
END FN_VALIDAR_PROMOCION_VIGENTE;
/

-- 1.3 Obtiene el estado más reciente registrado para un pedido
CREATE OR REPLACE FUNCTION FN_OBTENER_ESTADO_PEDIDO (
    p_id_pedido IN INTEGER
) RETURN VARCHAR2 IS
    v_estado VARCHAR2(50);
BEGIN
    SELECT estado
      INTO v_estado
      FROM (
          SELECT estado
            FROM HISTORIAL_ESTADO
           WHERE id_pedido = p_id_pedido
           ORDER BY fecha_hora DESC
      )
     WHERE ROWNUM = 1;

    RETURN v_estado;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN 'Sin estado';
END FN_OBTENER_ESTADO_PEDIDO;
/

-- ============================================================================
-- 2. PROCEDIMIENTOS ALMACENADOS (4)
-- ============================================================================

-- 2.1 Recalcula y actualiza PEDIDO.total (subtotal + costo_envio - descuentos)
CREATE OR REPLACE PROCEDURE PR_RECALCULAR_TOTAL_PEDIDO (
    p_id_pedido IN INTEGER
) IS
    v_subtotal    NUMBER(10,2);
    v_descuentos  NUMBER(10,2);
    v_costo_envio NUMBER(10,2);
    v_total       NUMBER(10,2);
BEGIN
    SELECT NVL(costo_envio, 0)
      INTO v_costo_envio
      FROM PEDIDO
     WHERE id_pedido = p_id_pedido;

    v_subtotal := FN_CALCULAR_SUBTOTAL_PEDIDO(p_id_pedido);

    SELECT NVL(SUM(NVL(monto_descontado, 0)), 0)
      INTO v_descuentos
      FROM PEDIDO_PROMOCION
     WHERE id_pedido = p_id_pedido;

    v_total := GREATEST(0, v_subtotal + v_costo_envio - v_descuentos);

    UPDATE PEDIDO
       SET total = v_total
     WHERE id_pedido = p_id_pedido;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        NULL; -- El pedido fue eliminado o aún no existe
END PR_RECALCULAR_TOTAL_PEDIDO;
/

-- 2.2 Registra una transición de estado evitando colisión en HISTORIAL_ESTADO_PK
CREATE OR REPLACE PROCEDURE PR_REGISTRAR_ESTADO_PEDIDO (
    p_id_pedido  IN INTEGER,
    p_estado     IN VARCHAR2,
    p_fecha_hora IN TIMESTAMP DEFAULT SYSTIMESTAMP
) IS
    v_ts     TIMESTAMP := NVL(p_fecha_hora, SYSTIMESTAMP);
    v_existe INTEGER;
BEGIN
    IF p_estado IS NULL THEN
        RAISE_APPLICATION_ERROR(-20010, 'El estado del pedido no puede ser nulo.');
    END IF;

    SELECT COUNT(*)
      INTO v_existe
      FROM HISTORIAL_ESTADO
     WHERE id_pedido = p_id_pedido
       AND fecha_hora = v_ts;

    WHILE v_existe > 0 LOOP
        v_ts := v_ts + NUMTODSINTERVAL(1, 'SECOND');
        SELECT COUNT(*)
          INTO v_existe
          FROM HISTORIAL_ESTADO
         WHERE id_pedido = p_id_pedido
           AND fecha_hora = v_ts;
    END LOOP;

    INSERT INTO HISTORIAL_ESTADO (id_pedido, fecha_hora, estado)
    VALUES (p_id_pedido, v_ts, p_estado);
END PR_REGISTRAR_ESTADO_PEDIDO;
/

-- 2.3 Aplica un código promocional vigente a un pedido y recalcula su total
CREATE OR REPLACE PROCEDURE PR_APLICAR_PROMOCION_PEDIDO (
    p_id_pedido    IN INTEGER,
    p_codigo_promo IN VARCHAR2
) IS
    v_id_promocion  PROMOCION.id_promocion%TYPE;
    v_tipo_desc     PROMOCION.tipo_descuento%TYPE;
    v_valor_desc    PROMOCION.valor_descuento%TYPE;
    v_fecha_pedido  PEDIDO.fecha_hora%TYPE;
    v_costo_envio   PEDIDO.costo_envio%TYPE;
    v_subtotal      NUMBER(10,2);
    v_monto_desc    NUMBER(10,2);
BEGIN
    BEGIN
        SELECT fecha_hora, NVL(costo_envio, 0)
          INTO v_fecha_pedido, v_costo_envio
          FROM PEDIDO
         WHERE id_pedido = p_id_pedido;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(-20020, 'El pedido indicado no existe.');
    END;

    BEGIN
        SELECT id_promocion, tipo_descuento, NVL(valor_descuento, 0)
          INTO v_id_promocion, v_tipo_desc, v_valor_desc
          FROM PROMOCION
         WHERE UPPER(TRIM(codigo)) = UPPER(TRIM(p_codigo_promo));
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(-20021, 'El código promocional no existe.');
    END;

    IF FN_VALIDAR_PROMOCION_VIGENTE(v_id_promocion, TRUNC(NVL(v_fecha_pedido, SYSDATE))) = 0 THEN
        RAISE_APPLICATION_ERROR(-20022, 'La promoción no está vigente para la fecha del pedido.');
    END IF;

    v_subtotal := FN_CALCULAR_SUBTOTAL_PEDIDO(p_id_pedido);

    IF UPPER(v_tipo_desc) = 'PORCENTAJE' THEN
        v_monto_desc := ROUND(v_subtotal * (v_valor_desc / 100), 2);
    ELSIF UPPER(v_tipo_desc) IN ('ENVÍO GRATIS', 'ENVIO GRATIS') THEN
        v_monto_desc := v_costo_envio;
    ELSE
        v_monto_desc := LEAST(v_valor_desc, v_subtotal + v_costo_envio);
    END IF;

    INSERT INTO PEDIDO_PROMOCION (id_pedido, id_promocion, monto_descontado)
    VALUES (p_id_pedido, v_id_promocion, v_monto_desc);

    PR_RECALCULAR_TOTAL_PEDIDO(p_id_pedido);
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        RAISE_APPLICATION_ERROR(-20023, 'Esta promoción ya fue aplicada al pedido.');
END PR_APLICAR_PROMOCION_PEDIDO;
/

-- 2.4 Escala un ticket de soporte a otro administrador y actualiza su atención
CREATE OR REPLACE PROCEDURE PR_ESCALAR_TICKET (
    p_id_ticket        IN INTEGER,
    p_id_admin_destino IN INTEGER,
    p_motivo           IN VARCHAR2
) IS
    v_cnt INTEGER;
BEGIN
    SELECT COUNT(*)
      INTO v_cnt
      FROM TICKET_SOPORTE
     WHERE id_ticket = p_id_ticket;

    IF v_cnt = 0 THEN
        RAISE_APPLICATION_ERROR(-20030, 'El ticket de soporte indicado no existe.');
    END IF;

    SELECT COUNT(*)
      INTO v_cnt
      FROM ADMINISTRADOR
     WHERE id_usuario = p_id_admin_destino;

    IF v_cnt = 0 THEN
        RAISE_APPLICATION_ERROR(-20031, 'El administrador destino no existe.');
    END IF;

    INSERT INTO ESCALAMIENTO (id_escalamiento, id_ticket, id_admin_destino, fecha, motivo)
    VALUES (NULL, p_id_ticket, p_id_admin_destino, SYSTIMESTAMP, p_motivo);

    UPDATE TICKET_SOPORTE
       SET id_admin_atiende = p_id_admin_destino,
           estado = CASE
                        WHEN estado IN ('Resuelto', 'Cerrado') THEN estado
                        ELSE 'En proceso'
                    END
     WHERE id_ticket = p_id_ticket;
END PR_ESCALAR_TICKET;
/

-- ============================================================================
-- 3. TRIGGERS DE NEGOCIO (7)
-- ============================================================================

-- 3.1 Compound trigger en DETALLE_PEDIDO:
--     - Valida cantidad > 0
--     - Autogenera num_linea cuando es NULL (sin error ORA-04091)
--     - Toma precio_sucursal (o precio_base) si precio_unitario es NULL
--     - Recalcula PEDIDO.total tras INSERT, UPDATE o DELETE
CREATE OR REPLACE TRIGGER TRG_DETPED_NEGOCIO
FOR INSERT OR UPDATE OR DELETE ON DETALLE_PEDIDO
COMPOUND TRIGGER

    TYPE t_num_map  IS TABLE OF INTEGER INDEX BY PLS_INTEGER;
    TYPE t_bool_map IS TABLE OF BOOLEAN INDEX BY PLS_INTEGER;

    g_max_linea t_num_map;
    g_pedidos   t_bool_map;

    BEFORE STATEMENT IS
    BEGIN
        g_max_linea.DELETE;
        g_pedidos.DELETE;

        IF INSERTING THEN
            FOR r IN (
                SELECT id_pedido, NVL(MAX(num_linea), 0) AS max_linea
                  FROM DETALLE_PEDIDO
                 GROUP BY id_pedido
            ) LOOP
                g_max_linea(r.id_pedido) := r.max_linea;
            END LOOP;
        END IF;
    END BEFORE STATEMENT;

    BEFORE EACH ROW IS
        v_id_sucursal SUCURSAL.id_sucursal%TYPE;
        v_precio      NUMBER(10,2);
    BEGIN
        IF INSERTING OR UPDATING THEN
            IF :NEW.cantidad IS NOT NULL AND :NEW.cantidad <= 0 THEN
                RAISE_APPLICATION_ERROR(-20001, 'La cantidad del detalle debe ser mayor a cero.');
            END IF;

            IF INSERTING AND :NEW.num_linea IS NULL THEN
                IF g_max_linea.EXISTS(:NEW.id_pedido) THEN
                    g_max_linea(:NEW.id_pedido) := g_max_linea(:NEW.id_pedido) + 1;
                ELSE
                    g_max_linea(:NEW.id_pedido) := 1;
                END IF;
                :NEW.num_linea := g_max_linea(:NEW.id_pedido);
            END IF;

            IF :NEW.precio_unitario IS NULL THEN
                SELECT id_sucursal
                  INTO v_id_sucursal
                  FROM PEDIDO
                 WHERE id_pedido = :NEW.id_pedido;

                BEGIN
                    SELECT precio_sucursal
                      INTO v_precio
                      FROM SUCURSAL_PRODUCTO
                     WHERE id_sucursal = v_id_sucursal
                       AND id_producto = :NEW.id_producto;
                EXCEPTION
                    WHEN NO_DATA_FOUND THEN
                        SELECT precio_base
                          INTO v_precio
                          FROM PRODUCTO
                         WHERE id_producto = :NEW.id_producto;
                END;

                :NEW.precio_unitario := NVL(v_precio, 0);
            END IF;
        END IF;
    END BEFORE EACH ROW;

    AFTER EACH ROW IS
    BEGIN
        IF INSERTING OR UPDATING THEN
            g_pedidos(:NEW.id_pedido) := TRUE;
        END IF;
        IF DELETING OR UPDATING THEN
            g_pedidos(:OLD.id_pedido) := TRUE;
        END IF;
    END AFTER EACH ROW;

    AFTER STATEMENT IS
        v_id_pedido PLS_INTEGER;
    BEGIN
        v_id_pedido := g_pedidos.FIRST;
        WHILE v_id_pedido IS NOT NULL LOOP
            PR_RECALCULAR_TOTAL_PEDIDO(v_id_pedido);
            v_id_pedido := g_pedidos.NEXT(v_id_pedido);
        END LOOP;

        g_max_linea.DELETE;
        g_pedidos.DELETE;
    END AFTER STATEMENT;

END TRG_DETPED_NEGOCIO;
/

-- 3.2 Compound trigger en PEDIDO_PROMOCION:
--     - Valida vigencia de la promoción respecto a la fecha del pedido
--     - Valida monto_descontado >= 0
--     - Recalcula PEDIDO.total tras INSERT, UPDATE o DELETE
CREATE OR REPLACE TRIGGER TRG_PEDPROM_NEGOCIO
FOR INSERT OR UPDATE OR DELETE ON PEDIDO_PROMOCION
COMPOUND TRIGGER

    TYPE t_bool_map IS TABLE OF BOOLEAN INDEX BY PLS_INTEGER;
    g_pedidos t_bool_map;

    BEFORE STATEMENT IS
    BEGIN
        g_pedidos.DELETE;
    END BEFORE STATEMENT;

    BEFORE EACH ROW IS
        v_fecha_pedido PEDIDO.fecha_hora%TYPE;
    BEGIN
        IF INSERTING OR UPDATING THEN
            IF :NEW.monto_descontado IS NOT NULL AND :NEW.monto_descontado < 0 THEN
                RAISE_APPLICATION_ERROR(-20002, 'El monto descontado no puede ser negativo.');
            END IF;

            SELECT fecha_hora
              INTO v_fecha_pedido
              FROM PEDIDO
             WHERE id_pedido = :NEW.id_pedido;

            IF FN_VALIDAR_PROMOCION_VIGENTE(:NEW.id_promocion, TRUNC(NVL(v_fecha_pedido, SYSDATE))) = 0 THEN
                RAISE_APPLICATION_ERROR(-20003, 'La promoción no se encuentra vigente para la fecha del pedido.');
            END IF;
        END IF;
    END BEFORE EACH ROW;

    AFTER EACH ROW IS
    BEGIN
        IF INSERTING OR UPDATING THEN
            g_pedidos(:NEW.id_pedido) := TRUE;
        END IF;
        IF DELETING OR UPDATING THEN
            g_pedidos(:OLD.id_pedido) := TRUE;
        END IF;
    END AFTER EACH ROW;

    AFTER STATEMENT IS
        v_id_pedido PLS_INTEGER;
    BEGIN
        v_id_pedido := g_pedidos.FIRST;
        WHILE v_id_pedido IS NOT NULL LOOP
            PR_RECALCULAR_TOTAL_PEDIDO(v_id_pedido);
            v_id_pedido := g_pedidos.NEXT(v_id_pedido);
        END LOOP;
        g_pedidos.DELETE;
    END AFTER STATEMENT;

END TRG_PEDPROM_NEGOCIO;
/

-- 3.3 Recalcula PEDIDO.total automáticamente si cambia costo_envio en un pedido
CREATE OR REPLACE TRIGGER TRG_PEDIDO_COSTO_ENVIO_BU
BEFORE UPDATE OF costo_envio ON PEDIDO
FOR EACH ROW
DECLARE
    v_subtotal   NUMBER(10,2);
    v_descuentos NUMBER(10,2);
BEGIN
    IF :NEW.costo_envio IS NOT NULL AND :NEW.costo_envio < 0 THEN
        RAISE_APPLICATION_ERROR(-20004, 'El costo de envío no puede ser negativo.');
    END IF;

    v_subtotal := FN_CALCULAR_SUBTOTAL_PEDIDO(:NEW.id_pedido);

    SELECT NVL(SUM(NVL(monto_descontado, 0)), 0)
      INTO v_descuentos
      FROM PEDIDO_PROMOCION
     WHERE id_pedido = :NEW.id_pedido;

    :NEW.total := GREATEST(0, v_subtotal + NVL(:NEW.costo_envio, 0) - v_descuentos);
END;
/

-- 3.4 Registra automáticamente el estado inicial 'Creado' en HISTORIAL_ESTADO
CREATE OR REPLACE TRIGGER TRG_PEDIDO_HISTORIAL_AI
AFTER INSERT ON PEDIDO
FOR EACH ROW
BEGIN
    PR_REGISTRAR_ESTADO_PEDIDO(
        p_id_pedido  => :NEW.id_pedido,
        p_estado     => 'Creado',
        p_fecha_hora => NVL(:NEW.fecha_hora, SYSTIMESTAMP)
    );
END;
/

-- 3.5 Valida coherencia temporal y distancia en ENTREGA
CREATE OR REPLACE TRIGGER TRG_ENTREGA_NEGOCIO_BIU
BEFORE INSERT OR UPDATE ON ENTREGA
FOR EACH ROW
BEGIN
    IF :NEW.hora_salida IS NOT NULL
       AND :NEW.hora_llegada IS NOT NULL
       AND :NEW.hora_llegada < :NEW.hora_salida THEN
        RAISE_APPLICATION_ERROR(-20005, 'La hora de llegada no puede ser anterior a la hora de salida.');
    END IF;

    IF :NEW.distancia_km IS NOT NULL AND :NEW.distancia_km < 0 THEN
        RAISE_APPLICATION_ERROR(-20006, 'La distancia en kilómetros no puede ser negativa.');
    END IF;
END;
/

-- 3.6 Registra cambios automáticos en HISTORIAL_ESTADO al despachar o completar ENTREGA
CREATE OR REPLACE TRIGGER TRG_ENTREGA_HISTORIAL_AIU
AFTER INSERT OR UPDATE OF hora_salida, hora_llegada ON ENTREGA
FOR EACH ROW
BEGIN
    IF INSERTING THEN
        IF :NEW.hora_llegada IS NOT NULL THEN
            PR_REGISTRAR_ESTADO_PEDIDO(:NEW.id_pedido, 'Entregado', :NEW.hora_llegada);
        ELSIF :NEW.hora_salida IS NOT NULL THEN
            PR_REGISTRAR_ESTADO_PEDIDO(:NEW.id_pedido, 'En camino', :NEW.hora_salida);
        END IF;
    ELSIF UPDATING THEN
        IF :OLD.hora_salida IS NULL AND :NEW.hora_salida IS NOT NULL THEN
            PR_REGISTRAR_ESTADO_PEDIDO(:NEW.id_pedido, 'En camino', :NEW.hora_salida);
        END IF;
        IF :OLD.hora_llegada IS NULL AND :NEW.hora_llegada IS NOT NULL THEN
            PR_REGISTRAR_ESTADO_PEDIDO(:NEW.id_pedido, 'Entregado', :NEW.hora_llegada);
        END IF;
    END IF;
END;
/

-- 3.7 Compound trigger en RESENA_REPARTIDOR:
--     - Valida calificación entre 1 y 5
--     - Actualiza automáticamente REPARTIDOR.calificacion_prom (sin ORA-04091)
CREATE OR REPLACE TRIGGER TRG_RESREP_ACT_PROM
FOR INSERT OR UPDATE OR DELETE ON RESENA_REPARTIDOR
COMPOUND TRIGGER

    TYPE t_bool_map IS TABLE OF BOOLEAN INDEX BY PLS_INTEGER;
    g_repartidores t_bool_map;

    BEFORE STATEMENT IS
    BEGIN
        g_repartidores.DELETE;
    END BEFORE STATEMENT;

    BEFORE EACH ROW IS
    BEGIN
        IF INSERTING OR UPDATING THEN
            IF :NEW.calificacion IS NOT NULL
               AND (:NEW.calificacion < 1 OR :NEW.calificacion > 5) THEN
                RAISE_APPLICATION_ERROR(-20007, 'La calificación del repartidor debe estar entre 1 y 5.');
            END IF;
        END IF;
    END BEFORE EACH ROW;

    AFTER EACH ROW IS
    BEGIN
        IF INSERTING OR UPDATING THEN
            g_repartidores(:NEW.id_repartidor) := TRUE;
        END IF;
        IF DELETING OR UPDATING THEN
            g_repartidores(:OLD.id_repartidor) := TRUE;
        END IF;
    END AFTER EACH ROW;

    AFTER STATEMENT IS
        v_id_rep   PLS_INTEGER;
        v_promedio NUMBER(10,2);
    BEGIN
        v_id_rep := g_repartidores.FIRST;
        WHILE v_id_rep IS NOT NULL LOOP
            SELECT NVL(ROUND(AVG(calificacion), 2), 0)
              INTO v_promedio
              FROM RESENA_REPARTIDOR
             WHERE id_repartidor = v_id_rep;

            UPDATE REPARTIDOR
               SET calificacion_prom = v_promedio
             WHERE id_usuario = v_id_rep;

            v_id_rep := g_repartidores.NEXT(v_id_rep);
        END LOOP;
        g_repartidores.DELETE;
    END AFTER STATEMENT;

END TRG_RESREP_ACT_PROM;
/
