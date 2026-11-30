# Arquitectura técnica

El sistema usa MVC en una aplicación WAR. Las vistas JSP presentan datos; los servlets procesan solicitudes; DAO y JDBC consultan H2. Algunos controladores ejecutan consultas JDBC directamente, por lo que la separación de persistencia no es completa.

```mermaid
flowchart TD
 B[Navegador] --> F[AuthFilter]
 F --> C[Servlets controladores]
 C --> V[JSP y recursos CSS JS]
 V --> B
 C --> D[DAO y JDBC]
 C --> P[PasswordService]
 D --> H[(H2)]
 I[InicioAplicacion e InicializarBD] --> H
```

| Paquete | Responsabilidad |
|---|---|
| com.brokian.controller | Login, logout, empleados, indicadores, actividad, resumen y usuarios. |
| com.brokian.dao | UsuarioDAO y EmpleadoDAO. |
| com.brokian.modelo | Usuario y Empleado. |
| com.brokian.service | Hash PBKDF2-HMAC-SHA256, 600000 iteraciones, salt aleatorio. |
| com.brokian.util | Conexión JDBC, inicialización y creación de primera cuenta. |
| WEB-INF | Vistas JSP internas. |

## Seguridad
AuthFilter verifica sesión, estado y rol de cuenta; los controladores aplican restricciones adicionales. El asesor se vincula a un empleado. Los hashes no permiten recuperar directamente la contraseña original. Se requieren pruebas de acceso directo y manipulación de identificadores, además de revisión de CSRF y configuración de producción.
