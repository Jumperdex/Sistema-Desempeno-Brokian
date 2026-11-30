# Evidencias de calidad

## Resultados locales (28/11/2026)
| Clase | Ejecutadas | Fallos | Errores |
|---|---:|---:|---:|
| IntegridadBDTest | 10 | 0 | 0 |
| PasswordServiceTest | 5 | 0 | 0 |
| CalculadoraMetasTest | 3 | 0 | 0 |
| Total | 18 | 0 | 0 |

Construcción Maven exitosa en 8.312 s. Archivo WAR generado. Las pruebas de integridad utilizan un esquema de prueba H2 en memoria, no la base real.

![Resultado local](imagenes/pruebas-locales.png)

## Integración continua
Java CI #6: ejecución exitosa en 19 s, con dos advertencias de versiones de acciones. Posteriormente se actualizó el workflow a v5 (commit b66c0d2); el usuario confirmó éxito, sin captura final detallada disponible aquí.

![Ejecución CI #6](imagenes/ci-ejecucion-6.png)

## Validaciones pendientes
| Caso | Resultado esperado | Estado |
|---|---|---|
| Acceso directo sin sesión | Redirección a login | Por documentar |
| Asesor consulta ID ajeno | Acceso denegado | Por verificar |
| Asesor modifica ID ajeno | Sin modificación | Por verificar |
| Cuenta eliminada con sesión | Invalidación siguiente solicitud | Por verificar |
| Migración de base existente | Conservación de datos | Por documentar |
| CSRF y solicitudes manipuladas | Rechazo seguro | Por verificar |
| Tiempo de reporte y satisfacción | Medición real contra objetivos | Por medir |

18/18 pruebas aprobadas no significa cobertura total. No se ha medido cobertura ni disponibilidad de producción.
