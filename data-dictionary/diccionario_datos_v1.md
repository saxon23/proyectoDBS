# Diccionario de Datos — Versión 1

- **Proyecto:** Sistema de Pedidos y Entregas a Domicilio (`proyDB`)
- **Equipo:** Equipo 6
- **Versión:** 1.0 (sujeta a refinamiento)
- **Motor base:** Oracle Database 21c
- **Fuente:** `diseño_entidad_relacion_Domigo.ddl`
- **Referencia de formato:** Karl Wiegers & Joy Beatty, *Software Requirements*, Cap. 13 (Figura 13-4)

## Convenciones

- **PK:** Llave primaria (*Primary Key*)
- **FK:** Llave foránea (*Foreign Key*)
- **UK:** Restricción de unicidad (*Unique Key*)
- **Nulo:** `NO` indica restricción `NOT NULL`; `SÍ` permite valores nulos.
- **Banderas (`NUMBER(1)`):** `1` = Sí / Activo / Verdadero, `0` = No / Inactivo / Falso.

---

## 1. Usuarios y Roles

### 1.1 `USUARIO`
Información base común a todos los usuarios registrados en la plataforma.

| Elemento de dato | Descripción | Tipo / Longitud | Nulo | Restricciones / Valores |
| :--- | :--- | :--- | :--- | :--- |
| `id_usuario` | Identificador único del usuario | `INTEGER` | NO | PK |
| `nombre_completo` | Nombre y apellidos del usuario | `VARCHAR2(255)` | SÍ | Texto libre |
| `correo` | Correo electrónico de contacto y acceso | `VARCHAR2(100)` | SÍ | UK (`USUARIO_CORREO_UK`) |
| `telefono` | Número telefónico del usuario | `VARCHAR2(20)` | SÍ | UK (`USUARIO_TEL_UK`) |
| `fecha_registro` | Fecha de alta del usuario en el sistema | `DATE` | SÍ | Formato fecha |

### 1.2 `CLIENTE`
Especialización de usuario que realiza pedidos en la plataforma.

| Elemento de dato | Descripción | Tipo / Longitud | Nulo | Restricciones / Valores |
| :--- | :--- | :--- | :--- | :--- |
| `id_usuario` | Identificador del cliente | `INTEGER` | NO | PK, FK -> `USUARIO(id_usuario)` |
| `puntos_fidelidad` | Puntos acumulados en el programa de lealtad | `INTEGER` | SÍ | Entero >= 0 |
| `fecha_nacimiento` | Fecha de nacimiento del cliente | `DATE` | SÍ | Formato fecha |

### 1.3 `REPARTIDOR`
Especialización de usuario encargado de realizar las entregas de pedidos.

| Elemento de dato | Descripción | Tipo / Longitud | Nulo | Restricciones / Valores |
| :--- | :--- | :--- | :--- | :--- |
| `id_usuario` | Identificador del repartidor | `INTEGER` | NO | PK, FK -> `USUARIO(id_usuario)` |
| `num_licencia` | Número de licencia de conducir | `VARCHAR2(50)` | SÍ | Alfanumérico |
| `calificacion_prom` | Calificación promedio obtenida en reseñas | `NUMBER(10,2)` | SÍ | Rango esperado 0.00 a 5.00 |
| `estado` | Estado operativo actual del repartidor | `VARCHAR2(50)` | SÍ | Ej. Disponible, En entrega, Inactivo |

### 1.4 `ADMINISTRADOR`
Especialización de usuario que gestiona sucursales, soporte y supervisión.

| Elemento de dato | Descripción | Tipo / Longitud | Nulo | Restricciones / Valores |
| :--- | :--- | :--- | :--- | :--- |
| `id_usuario` | Identificador del administrador | `INTEGER` | NO | PK, FK -> `USUARIO(id_usuario)` |
| `nivel_acceso` | Nivel de permisos asignado en el sistema | `VARCHAR2(50)` | SÍ | Ej. Soporte, Sucursal, Global |
| `id_supervisa` | Administrador superior jerárquico (relación recursiva) | `INTEGER` | SÍ | FK -> `ADMINISTRADOR(id_usuario)` |

### 1.5 `DIRECCION`
Direcciones de entrega registradas por cada cliente.

| Elemento de dato | Descripción | Tipo / Longitud | Nulo | Restricciones / Valores |
| :--- | :--- | :--- | :--- | :--- |
| `id_direccion` | Identificador único de la dirección | `INTEGER` | NO | PK |
| `id_cliente` | Cliente propietario de la dirección | `INTEGER` | NO | FK -> `CLIENTE(id_usuario)` |
| `alias` | Nombre corto para identificar la dirección | `VARCHAR2(50)` | SÍ | Ej. Casa, Trabajo |
| `calle` | Calle, número y referencias principales | `VARCHAR2(255)` | SÍ | Texto libre |
| `ciudad` | Ciudad correspondiente a la dirección | `VARCHAR2(100)` | SÍ | Texto libre |

### 1.6 `CUENTA_PAGO`
Configuración de saldo y método de pago preferido de un cliente.

| Elemento de dato | Descripción | Tipo / Longitud | Nulo | Restricciones / Valores |
| :--- | :--- | :--- | :--- | :--- |
| `id_cliente` | Cliente dueño de la cuenta de pago | `INTEGER` | NO | PK, FK -> `CLIENTE(id_usuario)` |
| `saldo_favor` | Saldo disponible a favor del cliente | `NUMBER(10,2)` | SÍ | Monto monetario >= 0 |
| `metodo_predeterminado` | Nombre del método de pago preferido | `VARCHAR2(50)` | SÍ | Ej. Tarjeta, Efectivo, Saldo |

---

## 2. Marcas, Sucursales y Catálogo

### 2.1 `MARCA`
Cadena comercial o restaurante registrado en la plataforma.

| Elemento de dato | Descripción | Tipo / Longitud | Nulo | Restricciones / Valores |
| :--- | :--- | :--- | :--- | :--- |
| `id_marca` | Identificador único de la marca | `INTEGER` | NO | PK |
| `nombre` | Nombre comercial de la marca | `VARCHAR2(100)` | SÍ | Texto libre |
| `tipo_cocina` | Especialidad gastronómica principal | `VARCHAR2(100)` | SÍ | Ej. Mexicana, Italiana, Rápida |
| `rfc` | Registro Federal de Contribuyentes de la marca | `VARCHAR2(20)` | SÍ | UK (`MARCA_RFC_UK`) |

### 2.2 `SUCURSAL`
Establecimiento físico perteneciente a una marca.

| Elemento de dato | Descripción | Tipo / Longitud | Nulo | Restricciones / Valores |
| :--- | :--- | :--- | :--- | :--- |
| `id_sucursal` | Identificador único de la sucursal | `INTEGER` | NO | PK |
| `id_marca` | Marca a la que pertenece la sucursal | `INTEGER` | NO | FK -> `MARCA(id_marca)` |
| `id_admin_responsable` | Administrador responsable de la sucursal | `INTEGER` | SÍ | FK -> `ADMINISTRADOR(id_usuario)` |
| `direccion` | Domicilio físico de la sucursal | `VARCHAR2(255)` | SÍ | Texto libre |
| `ciudad` | Ciudad donde se ubica la sucursal | `VARCHAR2(100)` | SÍ | Texto libre |

### 2.3 `HORARIO`
Horarios de operación por día de la semana de cada sucursal.

| Elemento de dato | Descripción | Tipo / Longitud | Nulo | Restricciones / Valores |
| :--- | :--- | :--- | :--- | :--- |
| `id_sucursal` | Sucursal a la que corresponde el horario | `INTEGER` | NO | PK, FK -> `SUCURSAL(id_sucursal)` |
| `dia_semana` | Día de la semana | `VARCHAR2(15)` | NO | PK; Ej. Lunes a Domingo |
| `hora_apertura` | Hora de inicio de servicio | `VARCHAR2(10)` | SÍ | Ej. `09:00` |
| `hora_cierre` | Hora de fin de servicio | `VARCHAR2(10)` | SÍ | Ej. `22:00` |

### 2.4 `CATEGORIA`
Clasificación jerárquica para agrupar productos.

| Elemento de dato | Descripción | Tipo / Longitud | Nulo | Restricciones / Valores |
| :--- | :--- | :--- | :--- | :--- |
| `id_categoria` | Identificador único de la categoría | `INTEGER` | NO | PK |
| `nombre` | Nombre de la categoría | `VARCHAR2(100)` | SÍ | Texto libre |
| `id_categoria_padre` | Categoría superior (jerarquía recursiva) | `INTEGER` | SÍ | FK -> `CATEGORIA(id_categoria)` |

### 2.5 `PRODUCTO`
Artículos o platillos ofrecidos por una marca.

| Elemento de dato | Descripción | Tipo / Longitud | Nulo | Restricciones / Valores |
| :--- | :--- | :--- | :--- | :--- |
| `id_producto` | Identificador único del producto | `INTEGER` | NO | PK |
| `id_marca` | Marca que ofrece el producto | `INTEGER` | NO | FK -> `MARCA(id_marca)` |
| `nombre` | Nombre del producto | `VARCHAR2(150)` | SÍ | Texto libre |
| `descripcion` | Descripción breve del producto | `VARCHAR2(255)` | SÍ | Texto libre |
| `precio_base` | Precio de referencia definido por la marca | `NUMBER(10,2)` | SÍ | Monto monetario >= 0 |

### 2.6 `PRODUCTO_CATEGORIA`
Tabla asociativa entre productos y categorías (relación M:N).

| Elemento de dato | Descripción | Tipo / Longitud | Nulo | Restricciones / Valores |
| :--- | :--- | :--- | :--- | :--- |
| `id_producto` | Producto clasificado | `INTEGER` | NO | PK, FK -> `PRODUCTO(id_producto)` |
| `id_categoria` | Categoría asignada al producto | `INTEGER` | NO | PK, FK -> `CATEGORIA(id_categoria)` |

### 2.7 `INGREDIENTE`
Catálogo de ingredientes que componen los productos.

| Elemento de dato | Descripción | Tipo / Longitud | Nulo | Restricciones / Valores |
| :--- | :--- | :--- | :--- | :--- |
| `id_ingrediente` | Identificador único del ingrediente | `INTEGER` | NO | PK |
| `nombre` | Nombre del ingrediente | `VARCHAR2(100)` | SÍ | Texto libre |
| `es_alergeno` | Indica si el ingrediente es un alérgeno | `NUMBER(1)` | SÍ | `0` = No, `1` = Sí |

### 2.8 `PRODUCTO_INGREDIENTE`
Receta o composición de ingredientes por producto (relación M:N).

| Elemento de dato | Descripción | Tipo / Longitud | Nulo | Restricciones / Valores |
| :--- | :--- | :--- | :--- | :--- |
| `id_producto` | Producto que contiene el ingrediente | `INTEGER` | NO | PK, FK -> `PRODUCTO(id_producto)` |
| `id_ingrediente` | Ingrediente utilizado | `INTEGER` | NO | PK, FK -> `INGREDIENTE(id_ingrediente)` |
| `cantidad` | Cantidad de ingrediente requerida | `NUMBER(10,2)` | SÍ | Valor numérico > 0 |
| `unidad` | Unidad de medida de la cantidad | `VARCHAR2(20)` | SÍ | Ej. g, ml, pza |

### 2.9 `SUCURSAL_PRODUCTO`
Disponibilidad, inventario y precio específico de un producto en una sucursal.

| Elemento de dato | Descripción | Tipo / Longitud | Nulo | Restricciones / Valores |
| :--- | :--- | :--- | :--- | :--- |
| `id_sucursal` | Sucursal que ofrece el producto | `INTEGER` | NO | PK, FK -> `SUCURSAL(id_sucursal)` |
| `id_producto` | Producto ofrecido | `INTEGER` | NO | PK, FK -> `PRODUCTO(id_producto)` |
| `precio_sucursal` | Precio de venta vigente en esa sucursal | `NUMBER(10,2)` | SÍ | Monto monetario >= 0 |
| `stock` | Cantidad disponible en inventario | `INTEGER` | SÍ | Entero >= 0 |
| `disponible` | Indica si el producto está activo para venta | `NUMBER(1)` | SÍ | `0` = No, `1` = Sí |

---

## 3. Pedidos, Pagos y Promociones

### 3.1 `PEDIDO`
Orden realizada por un cliente hacia una sucursal específica.

| Elemento de dato | Descripción | Tipo / Longitud | Nulo | Restricciones / Valores |
| :--- | :--- | :--- | :--- | :--- |
| `id_pedido` | Identificador único del pedido | `INTEGER` | NO | PK |
| `id_cliente` | Cliente que genera el pedido | `INTEGER` | NO | FK -> `CLIENTE(id_usuario)` |
| `id_sucursal` | Sucursal que prepara el pedido | `INTEGER` | NO | FK -> `SUCURSAL(id_sucursal)` |
| `id_direccion` | Dirección de entrega del pedido | `INTEGER` | NO | FK -> `DIRECCION(id_direccion)` |
| `tipo` | Modalidad del pedido | `VARCHAR2(50)` | SÍ | Ej. Domicilio, Recoger en sucursal |
| `fecha_hora` | Fecha y hora de creación del pedido | `TIMESTAMP` | SÍ | Marca de tiempo |
| `costo_envio` | Tarifa aplicada por el envío | `NUMBER(10,2)` | SÍ | Monto monetario >= 0 |
| `total` | Importe total final del pedido | `NUMBER(10,2)` | SÍ | Monto monetario >= 0 |

### 3.2 `DETALLE_PEDIDO`
Líneas de productos incluidos dentro de un pedido.

| Elemento de dato | Descripción | Tipo / Longitud | Nulo | Restricciones / Valores |
| :--- | :--- | :--- | :--- | :--- |
| `id_pedido` | Pedido al que pertenece la línea | `INTEGER` | NO | PK, FK -> `PEDIDO(id_pedido)` |
| `num_linea` | Número consecutivo de línea dentro del pedido | `INTEGER` | NO | PK; entero >= 1 |
| `id_producto` | Producto solicitado en la línea | `INTEGER` | NO | FK -> `PRODUCTO(id_producto)` |
| `cantidad` | Cantidad de unidades solicitadas | `INTEGER` | SÍ | Entero > 0 |
| `precio_unitario` | Precio unitario aplicado al momento de la compra | `NUMBER(10,2)` | SÍ | Monto monetario >= 0 |
| `notas` | Indicaciones especiales del cliente | `VARCHAR2(255)` | SÍ | Texto libre |

### 3.3 `HISTORIAL_ESTADO`
Bitácora cronológica de los cambios de estado de un pedido.

| Elemento de dato | Descripción | Tipo / Longitud | Nulo | Restricciones / Valores |
| :--- | :--- | :--- | :--- | :--- |
| `id_pedido` | Pedido cuyo estado cambió | `INTEGER` | NO | PK, FK -> `PEDIDO(id_pedido)` |
| `fecha_hora` | Fecha y hora del cambio de estado | `TIMESTAMP` | NO | PK |
| `estado` | Nombre del estado registrado | `VARCHAR2(50)` | SÍ | Ej. Creado, En preparación, En camino, Entregado, Cancelado |

### 3.4 `METODO_PAGO`
Catálogo de medios de pago aceptados por la plataforma.

| Elemento de dato | Descripción | Tipo / Longitud | Nulo | Restricciones / Valores |
| :--- | :--- | :--- | :--- | :--- |
| `id_metodo` | Identificador único del método de pago | `INTEGER` | NO | PK |
| `nombre` | Nombre del método de pago | `VARCHAR2(50)` | SÍ | Ej. Efectivo, Tarjeta crédito, Tarjeta débito |

### 3.5 `PAGO`
Registro de transacciones de pago asociadas a un pedido.

| Elemento de dato | Descripción | Tipo / Longitud | Nulo | Restricciones / Valores |
| :--- | :--- | :--- | :--- | :--- |
| `id_pago` | Identificador único del pago | `INTEGER` | NO | PK |
| `id_pedido` | Pedido al que corresponde el pago | `INTEGER` | NO | FK -> `PEDIDO(id_pedido)` |
| `id_metodo` | Método de pago utilizado | `INTEGER` | NO | FK -> `METODO_PAGO(id_metodo)` |
| `monto` | Cantidad monetaria pagada | `NUMBER(10,2)` | SÍ | Monto monetario > 0 |
| `fecha` | Fecha y hora de la transacción | `TIMESTAMP` | SÍ | Marca de tiempo |
| `estado` | Resultado o estado del pago | `VARCHAR2(50)` | SÍ | Ej. Pendiente, Aprobado, Rechazado, Reembolsado |

### 3.6 `PROMOCION`
Cupones o descuentos configurados con vigencia definida.

| Elemento de dato | Descripción | Tipo / Longitud | Nulo | Restricciones / Valores |
| :--- | :--- | :--- | :--- | :--- |
| `id_promocion` | Identificador único de la promoción | `INTEGER` | NO | PK |
| `codigo` | Código promocional aplicable por el cliente | `VARCHAR2(50)` | SÍ | UK (`PROMOCION_COD_UK`) |
| `tipo_descuento` | Tipo de cálculo del descuento | `VARCHAR2(50)` | SÍ | Ej. Porcentaje, Monto fijo, Envío gratis |
| `valor_descuento` | Magnitud del descuento | `NUMBER(10,2)` | SÍ | Valor numérico >= 0 |
| `vigencia_inicio` | Fecha de inicio de validez | `DATE` | SÍ | Formato fecha |
| `vigencia_fin` | Fecha de término de validez | `DATE` | SÍ | >= `vigencia_inicio` |

### 3.7 `PEDIDO_PROMOCION`
Promociones aplicadas efectivamente a un pedido.

| Elemento de dato | Descripción | Tipo / Longitud | Nulo | Restricciones / Valores |
| :--- | :--- | :--- | :--- | :--- |
| `id_pedido` | Pedido beneficiado | `INTEGER` | NO | PK, FK -> `PEDIDO(id_pedido)` |
| `id_promocion` | Promoción aplicada | `INTEGER` | NO | PK, FK -> `PROMOCION(id_promocion)` |
| `monto_descontado` | Importe total descontado al pedido | `NUMBER(10,2)` | SÍ | Monto monetario >= 0 |

### 3.8 `PROMOCION_CATEGORIA`
Categorías a las que aplica una promoción (relación M:N).

| Elemento de dato | Descripción | Tipo / Longitud | Nulo | Restricciones / Valores |
| :--- | :--- | :--- | :--- | :--- |
| `id_promocion` | Promoción configurada | `INTEGER` | NO | PK, FK -> `PROMOCION(id_promocion)` |
| `id_categoria` | Categoría participante | `INTEGER` | NO | PK, FK -> `CATEGORIA(id_categoria)` |

### 3.9 `PROMOCION_MARCA`
Marcas participantes en una promoción (relación M:N).

| Elemento de dato | Descripción | Tipo / Longitud | Nulo | Restricciones / Valores |
| :--- | :--- | :--- | :--- | :--- |
| `id_promocion` | Promoción configurada | `INTEGER` | NO | PK, FK -> `PROMOCION(id_promocion)` |
| `id_marca` | Marca participante | `INTEGER` | NO | PK, FK -> `MARCA(id_marca)` |

### 3.10 `PROMOCION_PRODUCTO`
Productos específicos incluidos en una promoción (relación M:N).

| Elemento de dato | Descripción | Tipo / Longitud | Nulo | Restricciones / Valores |
| :--- | :--- | :--- | :--- | :--- |
| `id_promocion` | Promoción configurada | `INTEGER` | NO | PK, FK -> `PROMOCION(id_promocion)` |
| `id_producto` | Producto participante | `INTEGER` | NO | PK, FK -> `PRODUCTO(id_producto)` |

---

## 4. Logística, Entregas y Vehículos

### 4.1 `VEHICULO`
Vehículos de reparto asociados a una sucursal.

| Elemento de dato | Descripción | Tipo / Longitud | Nulo | Restricciones / Valores |
| :--- | :--- | :--- | :--- | :--- |
| `id_vehiculo` | Identificador único del vehículo | `INTEGER` | NO | PK |
| `id_sucursal` | Sucursal a la que pertenece el vehículo | `INTEGER` | NO | FK -> `SUCURSAL(id_sucursal)` |
| `placa` | Placa o matrícula vehicular | `VARCHAR2(20)` | SÍ | UK (`VEHICULO_PLACA_UK`) |
| `capacidad` | Capacidad de carga del vehículo | `NUMBER(10,2)` | SÍ | Valor numérico > 0 |
| `activo` | Indica si el vehículo está en servicio | `NUMBER(1)` | SÍ | `0` = Inactivo, `1` = Activo |

### 4.2 `ASIGNACION_VEHICULO`
Historial de asignación de vehículos a repartidores por periodo.

| Elemento de dato | Descripción | Tipo / Longitud | Nulo | Restricciones / Valores |
| :--- | :--- | :--- | :--- | :--- |
| `id_repartidor` | Repartidor asignado | `INTEGER` | NO | PK, FK -> `REPARTIDOR(id_usuario)` |
| `id_vehiculo` | Vehículo asignado | `INTEGER` | NO | PK, FK -> `VEHICULO(id_vehiculo)` |
| `fecha_inicio` | Fecha de inicio de la asignación | `DATE` | NO | PK |
| `fecha_fin` | Fecha de término de la asignación | `DATE` | SÍ | Nulo si la asignación sigue vigente |

### 4.3 `ENTREGA`
Información operativa del envío de un pedido por un repartidor.

| Elemento de dato | Descripción | Tipo / Longitud | Nulo | Restricciones / Valores |
| :--- | :--- | :--- | :--- | :--- |
| `id_pedido` | Pedido entregado (relación 1:1 con pedido) | `INTEGER` | NO | PK, FK -> `PEDIDO(id_pedido)` |
| `id_repartidor` | Repartidor que realiza la entrega | `INTEGER` | NO | FK -> `REPARTIDOR(id_usuario)` |
| `hora_salida` | Fecha y hora de salida de la sucursal | `TIMESTAMP` | SÍ | Marca de tiempo |
| `hora_llegada` | Fecha y hora de entrega al cliente | `TIMESTAMP` | SÍ | >= `hora_salida` |
| `distancia_km` | Distancia recorrida en kilómetros | `NUMBER(10,2)` | SÍ | Valor numérico >= 0 |

### 4.4 `PROPINA`
Propinas otorgadas a un repartidor con motivo de un pedido.

| Elemento de dato | Descripción | Tipo / Longitud | Nulo | Restricciones / Valores |
| :--- | :--- | :--- | :--- | :--- |
| `id_propina` | Identificador único de la propina | `INTEGER` | NO | PK |
| `id_pedido` | Pedido asociado a la propina | `INTEGER` | NO | FK -> `PEDIDO(id_pedido)` |
| `id_repartidor` | Repartidor que recibe la propina | `INTEGER` | NO | FK -> `REPARTIDOR(id_usuario)` |
| `monto` | Cantidad monetaria de la propina | `NUMBER(10,2)` | SÍ | Monto monetario > 0 |
| `fecha` | Fecha y hora del registro de la propina | `TIMESTAMP` | SÍ | Marca de tiempo |

---

## 5. Reseñas y Soporte

### 5.1 `RESENA_PRODUCTO`
Evaluación realizada sobre un producto dentro de un pedido.

| Elemento de dato | Descripción | Tipo / Longitud | Nulo | Restricciones / Valores |
| :--- | :--- | :--- | :--- | :--- |
| `id_resena` | Identificador único de la reseña | `INTEGER` | NO | PK |
| `id_pedido` | Pedido en el que se adquirió el producto | `INTEGER` | NO | FK -> `PEDIDO(id_pedido)` |
| `id_producto` | Producto evaluado | `INTEGER` | NO | FK -> `PRODUCTO(id_producto)` |
| `calificacion` | Puntuación otorgada al producto | `INTEGER` | SÍ | Escala esperada 1 a 5 |
| `comentario` | Opinión escrita del cliente | `VARCHAR2(255)` | SÍ | Texto libre |

### 5.2 `RESENA_REPARTIDOR`
Evaluación realizada sobre el desempeño de un repartidor en un pedido.

| Elemento de dato | Descripción | Tipo / Longitud | Nulo | Restricciones / Valores |
| :--- | :--- | :--- | :--- | :--- |
| `id_resena` | Identificador único de la reseña | `INTEGER` | NO | PK |
| `id_pedido` | Pedido entregado | `INTEGER` | NO | FK -> `PEDIDO(id_pedido)` |
| `id_repartidor` | Repartidor evaluado | `INTEGER` | NO | FK -> `REPARTIDOR(id_usuario)` |
| `calificacion` | Puntuación otorgada al repartidor | `INTEGER` | SÍ | Escala esperada 1 a 5 |
| `comentario` | Opinión escrita del cliente | `VARCHAR2(255)` | SÍ | Texto libre |

### 5.3 `RESENA_SUCURSAL`
Evaluación realizada sobre el servicio de una sucursal en un pedido.

| Elemento de dato | Descripción | Tipo / Longitud | Nulo | Restricciones / Valores |
| :--- | :--- | :--- | :--- | :--- |
| `id_resena` | Identificador único de la reseña | `INTEGER` | NO | PK |
| `id_pedido` | Pedido atendido por la sucursal | `INTEGER` | NO | FK -> `PEDIDO(id_pedido)` |
| `id_sucursal` | Sucursal evaluada | `INTEGER` | NO | FK -> `SUCURSAL(id_sucursal)` |
| `calificacion` | Puntuación otorgada a la sucursal | `INTEGER` | SÍ | Escala esperada 1 a 5 |
| `comentario` | Opinión escrita del cliente | `VARCHAR2(255)` | SÍ | Texto libre |

### 5.4 `TICKET_SOPORTE`
Incidencias o solicitudes de atención reportadas sobre un pedido.

| Elemento de dato | Descripción | Tipo / Longitud | Nulo | Restricciones / Valores |
| :--- | :--- | :--- | :--- | :--- |
| `id_ticket` | Identificador único del ticket | `INTEGER` | NO | PK |
| `id_pedido` | Pedido relacionado con la incidencia | `INTEGER` | NO | FK -> `PEDIDO(id_pedido)` |
| `id_admin_atiende` | Administrador asignado para atender el ticket | `INTEGER` | SÍ | FK -> `ADMINISTRADOR(id_usuario)` |
| `asunto` | Título o resumen breve del problema | `VARCHAR2(100)` | SÍ | Texto libre |
| `estado` | Estado actual del ticket | `VARCHAR2(50)` | SÍ | Ej. Abierto, En proceso, Resuelto, Cerrado |
| `fecha_apertura` | Fecha y hora de creación del ticket | `TIMESTAMP` | SÍ | Marca de tiempo |

### 5.5 `ESCALAMIENTO`
Registro de derivaciones de un ticket de soporte a otro administrador.

| Elemento de dato | Descripción | Tipo / Longitud | Nulo | Restricciones / Valores |
| :--- | :--- | :--- | :--- | :--- |
| `id_escalamiento` | Identificador único del escalamiento | `INTEGER` | NO | PK |
| `id_ticket` | Ticket que se escala | `INTEGER` | NO | FK -> `TICKET_SOPORTE(id_ticket)` |
| `id_admin_destino` | Administrador que recibe el ticket escalado | `INTEGER` | NO | FK -> `ADMINISTRADOR(id_usuario)` |
| `fecha` | Fecha y hora en que se realizó el escalamiento | `TIMESTAMP` | SÍ | Marca de tiempo |
| `motivo` | Razón por la cual se escaló el ticket | `VARCHAR2(255)` | SÍ | Texto libre |
