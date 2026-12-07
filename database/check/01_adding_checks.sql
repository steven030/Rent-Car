
-- Verificando taria sea positiva
Alter table categorias_vehiculo
add constraint chk_tarifa_positiva check (tarifa_diaria>0);
 
-- Verificando que el anio del vehiculo se mayor a 1990
Alter table vehiculos 
add constraint chk_anioV check (anio >=1990);

-- Verificando kilometra se 0 o mayor
Alter table vehiculos
add constraint chk_kilometraje_positivo check (kilometraje >= 0);

-- Verificando el estado del vehiculo
alter table vehiculos
add constraint chk_estado_vehiculo check (estado in ('DISPONIBLE','ALQUILADO','MANTENIMIENTO','BAJA'));

-- Verificando tipo de mantimiento
alter table mantenimientos
add constraint chk_tipo_mantenimento check (tipo in ('PREVENTIVO','CORRECTIVO'));

-- Verificado  que el costo sea positivo
alter table mantenimientos
add constraint chk_costo_positivo check (costo >= 0);

-- verificando que la fecha de fin de la reserva sea mayor que la fecha de inicio
alter table reservas
add constraint chk_fecha_valida check (fecha_fin > fecha_inicio);

-- verificando que el estado contenga una opcion valida
alter table reservas
add constraint chk_estado_valido check (estado in ('PENDIENTE','CONFIRMADA','CANCELADA','UTILIZADA'));

-- Verificar que fecha decolucion prevista sea mayor o igual a la fecha de salida
alter table alquileres
add constraint chk_fecha_devolucion_prevista check (fecha_devolucion_prevista >= fecha_salida);

-- Verificar que km_salida sea >= 0
alter table alquileres
add constraint chk_km_salida check (km_salida >= 0);

-- Verificar que total > = 0
alter table alquileres
add constraint chk_total check (total >= 0 );

-- Verificar estado alquiler
alter table alquileres 
add constraint chk_estado_alquiler check (estado in ('ACTIVO','FINALIZADO','CANCELADO') );

--verificar estado del metodo de pago
alter table metodos_pago 
add constraint chk_estado_metodoP check (activo in (0,1));

--verificado monto del pago
alter table pagos
add constraint chk_monto_pago check (monto > 0);

--verificar km_llegada sea mayor a 0  en devoluciones
alter table devoluciones
add constraint chk_km_llegada check ( km_llegada >= 0);

--verificado monto sea positivo en multas
alter table multas
add constraint chk_monto_multas check (monto > 0);

--verificar estado de pago de multa
alter table multas
add constraint chk_estado_pagado check (pagada in (0,1));

--verificar costo diario del seguro sea >= 0
alter table seguros
add constraint chk_costo_diadio_seguro check (costo_diario >= 0);

--verificar costo total del alquiler del seguro 
alter table alquiler_seguro
add constraint chk_costo_total_alSeguro check (costo_total >= 0);
