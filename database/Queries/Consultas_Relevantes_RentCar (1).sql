/* ============================================================
   RENT-CAR - CONSULTAS RELEVANTES PARA EL NEGOCIO
   Oracle SQL / SQL Developer
   ============================================================ */
PROMPT ============================================================
PROMPT 1. VEHICULOS DISPONIBLES PARA ALQUILER
PROMPT ============================================================

SELECT ID_VEHICULO, PLACA, MARCA, MODELO, ANIO, CATEGORIA,
       TARIFA_DIARIA, SUCURSAL, CIUDAD
FROM VW_VEHICULOS_LISTOS
ORDER BY TARIFA_DIARIA;


PROMPT ============================================================
PROMPT 2. VEHICULOS CON MAYOR DEMANDA
PROMPT ============================================================

/* 2. VEHICULOS CON MAYOR DEMANDA
   Identifica los vehículos que más veces han sido alquilados. */
SELECT V.ID_VEHICULO, V.PLACA, V.MARCA, V.MODELO,
       COUNT(A.ID_ALQUILER) AS TOTAL_ALQUILERES
FROM VEHICULOS V
LEFT JOIN ALQUILERES A ON A.ID_VEHICULO = V.ID_VEHICULO
GROUP BY V.ID_VEHICULO, V.PLACA, V.MARCA, V.MODELO
ORDER BY TOTAL_ALQUILERES DESC;



PROMPT ============================================================
PROMPT 3. ALQUILERES ACTIVOS
PROMPT ============================================================
/* 3. ALQUILERES ACTIVOS
   Permite supervisar las unidades que están fuera de la sucursal. */
SELECT ID_ALQUILER, CLIENTE,
       PLACA, MARCA, MODELO, FECHA_SALIDA,
       FECHA_DEVOLUCION_PREVISTA, TOTAL
FROM VW_ALQUILERES_ACTIVOS
ORDER BY FECHA_DEVOLUCION_PREVISTA;

PROMPT ============================================================
PROMPT 4. ALQUILERES CON DEVOLUCION VENCIDA
PROMPT ============================================================
/* 4. ALQUILERES CON DEVOLUCION VENCIDA
   Detecta alquileres activos cuya fecha prevista ya pasó. */
SELECT ID_ALQUILER, CLIENTE,
       PLACA, MARCA, MODELO, FECHA_DEVOLUCION_PREVISTA
FROM VW_ALQUILERES_ACTIVOS
WHERE FECHA_DEVOLUCION_PREVISTA < SYSDATE
ORDER BY FECHA_DEVOLUCION_PREVISTA;


PROMPT ============================================================
PROMPT 5. INGRESOS POR MES
PROMPT ============================================================
/* 5. INGRESOS POR MES
   Muestra los ingresos registrados en alquileres, agrupados por mes.
   Nota: utiliza ALQUILERES.TOTAL como importe del alquiler. */
SELECT TRUNC(FECHA_SALIDA, 'MM') AS MES,
       COUNT(*) AS CANTIDAD_ALQUILERES,
       SUM(TOTAL) AS INGRESOS_ALQUILERES
FROM ALQUILERES
GROUP BY TRUNC(FECHA_SALIDA, 'MM')
ORDER BY MES DESC;


PROMPT ============================================================
PROMPT 6. CLIENTES CON MAYOR CANTIDAD DE ALQUILERES
PROMPT ============================================================
/* 6. CLIENTES CON MAYOR CANTIDAD DE ALQUILERES
   Ayuda a identificar clientes frecuentes. */
SELECT
    C.ID_CLIENTE,
    C.NOMBRE || ' ' || C.APELLIDO AS CLIENTE,
    COUNT(A.ID_ALQUILER) AS TOTAL_ALQUILERES,
    NVL(SUM(A.TOTAL), 0) AS TOTAL_GENERADO
FROM CLIENTES C
JOIN ALQUILERES A
    ON A.ID_CLIENTE = C.ID_CLIENTE
GROUP BY C.ID_CLIENTE, C.NOMBRE, C.APELLIDO
ORDER BY TOTAL_ALQUILERES DESC, TOTAL_GENERADO DESC;


PROMPT ============================================================
PROMPT 7. VEHICULOS CON MAYOR GASTO DE MANTENIMIENTO
PROMPT ============================================================
/* 7. VEHICULOS CON MAYOR GASTO DE MANTENIMIENTO
   Permite identificar unidades que acumulan costos de reparación. */
SELECT V.ID_VEHICULO, V.PLACA, V.MARCA, V.MODELO,
       COUNT(M.ID_MANTENIMIENTO) AS CANTIDAD_MANTENIMIENTOS,
       NVL(SUM(M.COSTO), 0) AS COSTO_TOTAL_MANTENIMIENTO
FROM VEHICULOS V
LEFT JOIN MANTENIMIENTOS M ON M.ID_VEHICULO = V.ID_VEHICULO
GROUP BY V.ID_VEHICULO, V.PLACA, V.MARCA, V.MODELO
ORDER BY COSTO_TOTAL_MANTENIMIENTO DESC;


PROMPT ============================================================
PROMPT 8. MULTAS PENDIENTES DE PAGO
PROMPT ============================================================
/* 8. MULTAS PENDIENTES DE PAGO
   Facilita el seguimiento de multas que aún no han sido pagadas. */
SELECT
    M.ID_MULTA,
    M.ID_ALQUILER,
    M.MOTIVO,
    M.MONTO,
    M.FECHA,
    C.NOMBRE || ' ' || C.APELLIDO AS CLIENTE,
    V.PLACA
FROM MULTAS M
JOIN ALQUILERES A
    ON A.ID_ALQUILER = M.ID_ALQUILER
JOIN CLIENTES C
    ON C.ID_CLIENTE = A.ID_CLIENTE
JOIN VEHICULOS V
    ON V.ID_VEHICULO = A.ID_VEHICULO
WHERE M.PAGADA = 0
ORDER BY M.FECHA;

PROMPT ============================================================
PROMPT 9. INGRESOS SEGUN METODO DE PAGO
PROMPT ============================================================
/* 9. INGRESOS SEGUN METODO DE PAGO
   Compara el monto recibido mediante los distintos métodos de pago. */
SELECT MP.NOMBRE AS METODO_PAGO,
       COUNT(P.ID_PAGO) AS CANTIDAD_PAGOS,
       SUM(P.MONTO) AS TOTAL_RECIBIDO
FROM METODOS_PAGO MP
JOIN PAGOS P ON P.ID_METODO_PAGO = MP.ID_METODO_PAGO
GROUP BY MP.ID_METODO_PAGO, MP.NOMBRE
ORDER BY TOTAL_RECIBIDO DESC;

PROMPT ============================================================
PROMPT 10. DESEMPEÑO DE SUCURSALES POR INGRESOS DE ALQUILERES
PROMPT ============================================================
/* 10. DESEMPEÑO DE SUCURSALES POR INGRESOS DE ALQUILERES
    Compara la actividad de cada sucursal a partir de los alquileres
    vinculados a vehículos que pertenecen a esa sucursal. */
SELECT S.ID_SUCURSAL, S.NOMBRE AS SUCURSAL, S.CIUDAD,
       COUNT(A.ID_ALQUILER) AS CANTIDAD_ALQUILERES,
       NVL(SUM(A.TOTAL), 0) AS INGRESOS_ALQUILERES
FROM SUCURSALES S
LEFT JOIN VEHICULOS V ON V.ID_SUCURSAL = S.ID_SUCURSAL
LEFT JOIN ALQUILERES A ON A.ID_VEHICULO = V.ID_VEHICULO
GROUP BY S.ID_SUCURSAL, S.NOMBRE, S.CIUDAD
ORDER BY INGRESOS_ALQUILERES DESC;

PROMPT ============================================================
PROMPT 11. RENTABILIDAD / RESUMEN POR VEHICULO
PROMPT ============================================================
/* 11. RENTABILIDAD / RESUMEN POR VEHICULO
    Consulta la vista creada para comparar ingresos y costos por unidad.
    Ajusta los nombres de columnas si tu vista tiene otros alias. */
SELECT *
FROM VW_RENTABILIDAD_VEHICULOS
ORDER BY RESULTADO_OPERATIVO DESC;
