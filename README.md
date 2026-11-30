# BrokianPerformance

### Sistema Integral de Gestión del Desempeño

![Java](https://img.shields.io/badge/Java-17-orange)
![Tomcat](https://img.shields.io/badge/Tomcat-9-yellow)
![Maven](https://img.shields.io/badge/Maven-Build-red)
![H2](https://img.shields.io/badge/Database-H2-blue)
![JUnit](https://img.shields.io/badge/Tests-18%20Passed-brightgreen)

## Descripción

BrokianPerformance es un sistema web desarrollado para centralizar la información del personal y facilitar el seguimiento de indicadores de desempeño de la sucursal Brokian.

El proyecto fue desarrollado como parte del Tetramestre Empresarial I de Universidad Tecmilenio, aplicando la metodología de cascada.

## Problema y solución

La administración de información mediante registros independientes dificulta el seguimiento de metas, la consulta de indicadores y la generación de reportes.

BrokianPerformance centraliza estos procesos en una plataforma que facilita la consulta de información y apoya la toma de decisiones.

## Funcionalidades

- Inicio y cierre de sesión.
- Administración de usuarios y permisos.
- Gestión de empleados.
- Registro de asistencia.
- Registro de ventas.
- Administración de metas mensuales.
- Registro de llamadas y citas.
- Gestión de vacaciones y bajas.
- Dashboard de indicadores y gráficas.
- Panel individual para asesores.
- Generación de reportes y exportación CSV.
- Eliminación de registros exclusiva para administradores.
- Diseño adaptable a computadoras, tablets y celulares.
- Persistencia de información mediante H2.

## Tecnologías utilizadas

| Tecnología | Aplicación |
|---|---|
| Java 17 | Backend |
| JSP y Servlets | Aplicación web |
| Apache Tomcat 9 | Servidor de aplicaciones |
| H2 2.3.232 | Base de datos |
| JDBC | Acceso a datos |
| Maven | Dependencias y compilación |
| HTML, CSS y JavaScript | Interfaz de usuario |
| JUnit 5.11.4 | Pruebas automatizadas |
| Git y GitHub | Control de versiones |
| GitHub Actions | Integración continua |

## Arquitectura

El sistema utiliza el patrón MVC (Modelo-Vista-Controlador), separando la presentación, la lógica de negocio y el acceso a datos para facilitar su mantenimiento.

## Seguridad

El sistema incorpora cuatro roles de usuario:

- ADMIN: administración general del sistema.
- RH: gestión de recursos humanos.
- LIDER: seguimiento de indicadores y actividad del personal.
- ASESOR: acceso a su información autorizada.

Se implementaron contraseñas protegidas mediante hash, control de sesiones, restricciones de acceso y validaciones administrativas para la eliminación de registros.

## Instalación

### Requisitos

- JDK 17 o compatible.
- Apache Maven.
- Apache Tomcat 9.
- Git.

### Clonar el repositorio

```bash
git clone https://github.com/Jumperdex/Sistema-Desempeno-Brokian.git
cd Sistema-Desempeno-Brokian
git checkout main
```

### Compilar el proyecto

```bash
mvn clean verify
```

El archivo generado se encuentra en:

```text
target/BrokianPerformance.war
```

Desplegar el archivo WAR en Apache Tomcat y consultar el manual de instalación para configurar la primera cuenta de administrador.

## Pruebas y calidad

Resultados de las pruebas automatizadas del 29 de noviembre de 2026:

| Indicador | Resultado |
|---|---|
| Pruebas ejecutadas | 18 |
| Pruebas aprobadas | 18 |
| Fallos | 0 |
| Errores | 0 |
| Pruebas omitidas | 0 |
| Tiempo de compilación | 7.980 segundos |
| Resultado | BUILD SUCCESS |

Las pruebas incluyen validaciones de integridad de base de datos, protección de contraseñas y cálculo de metas.

GitHub Actions permite automatizar la compilación, ejecución de pruebas y generación de artefactos.

## Documentación

- [Manual de instalación](docs/manual-instalacion.md)
- [Manual de usuario](docs/manual-usuario.md)
- [Arquitectura del sistema](docs/arquitectura.md)
- [Base de datos](docs/base-de-datos.md)
- [Documentación de pruebas](docs/pruebas.md)
- [Historial de cambios](CHANGELOG.md)

## Control de versiones

El desarrollo se organizó mediante las siguientes ramas:

- `main`: versión principal.
- `develop`: integración de funcionalidades.
- `feature/backend`: desarrollo de funcionalidades.

Los cambios se integran mediante Pull Requests y comprobaciones automatizadas.

## Roadmap

### Funcionalidades implementadas

- [x] Autenticación y control de usuarios.
- [x] Gestión de empleados.
- [x] Registro de asistencia, ventas y metas.
- [x] Dashboard y reportes.
- [x] Gestión de actividad comercial y recursos humanos.
- [x] Compatibilidad con dispositivos móviles.
- [x] Eliminación administrativa de registros.
- [x] Pruebas automatizadas.
- [x] Integración continua.
- [x] Documentación técnica.

### Mejoras futuras

- [ ] Exportación avanzada a Excel y PDF.
- [ ] Notificaciones automáticas.
- [ ] Historial de acciones administrativas.
- [ ] Copias de seguridad automatizadas.
- [ ] Despliegue en un servidor con HTTPS.
- [ ] Ampliación de pruebas de seguridad y autorización.

## Estado del proyecto

Prototipo académico funcional. Las pruebas automatizadas aprobadas no representan una certificación completa de seguridad. Para su implementación en producción se requiere una revisión adicional de seguridad, infraestructura y protección de datos.

## Autor

**Juan Felipe**

Universidad Tecmilenio

Tetramestre Empresarial I

2026