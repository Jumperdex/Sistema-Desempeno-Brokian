# Modelo de datos

```mermaid
erDiagram
 EMPLEADOS |o--o| USUARIOS : vincula
 EMPLEADOS ||--o{ ASISTENCIA : registra
 EMPLEADOS ||--o{ VENTAS : realiza
 EMPLEADOS ||--o{ METAS : tiene
 EMPLEADOS ||--o{ LLAMADAS : realiza
 EMPLEADOS ||--o{ CITAS : agenda
 EMPLEADOS ||--o{ VACACIONES : solicita
 EMPLEADOS ||--o{ BAJAS : registra
```

| Tabla | Campos principales |
|---|---|
| usuarios | id, nombre, usuario, password (hash), rol, activo, empleado_id |
| empleados | id, nombre, apellido, correo, telefono, puesto, area, fecha_ingreso, activo |
| asistencia | id, empleado_id, fecha, hora_entrada, hora_salida, estado, observaciones |
| ventas | id, empleado_id, cliente, producto, monto, fecha, estado |
| metas | id, empleado_id, mes, anio, meta_ventas, meta_monto, meta_llamadas, meta_citas |
| llamadas | id, empleado_id, cliente, telefono, fecha, resultado, observaciones |
| citas | id, empleado_id, cliente, telefono, fecha, hora, estado, observaciones |
| vacaciones | id, empleado_id, fecha_inicio, fecha_fin, motivo, estado |
| bajas | id, empleado_id, fecha, motivo, tipo |

Todas tienen id como clave primaria. Las tablas de actividad referencian empleados. Usuario es único; empleado_id en usuarios admite vínculo opcional y un índice único. Asistencia es única por empleado y fecha; metas por empleado, mes y año. Ventas exige monto no negativo; vacaciones exige fecha final no anterior a inicial; mes entre 1 y 12. El campo area se agrega desde EmpleadoDAO y la migración de roles desde InicializarBD.
