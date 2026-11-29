# BrokianPerformance

Sistema web de seguimiento del desempeño de la sucursal Brokian. Proyecto del Tetramestre Empresarial I, Universidad Tecmilenio.

## Problema y solución
La dispersión de registros comerciales y de personal dificulta consultar indicadores oportunamente. El sistema centraliza empleados, asistencia, ventas, metas, llamadas, citas, vacaciones y bajas; presenta indicadores mensuales y reportes exportables para apoyar decisiones.

## Tecnologías
Java 17, JSP y Servlets (API Jakarta EE 8, paquetes `javax.servlet`), Tomcat 9, Maven, H2 2.3.232, JUnit 5.11.4, HTML, CSS y JavaScript. Arquitectura MVC con acceso JDBC.

## Funcionalidades
- Autenticación, cierre de sesión, administración de cuentas y roles ADMIN, RH, LIDER y ASESOR.
- Gestión de empleados y actividad comercial y de RH.
- Dashboard ejecutivo, panel personal de asesor y metas mensuales.
- Reportes filtrables, CSV compatible con Excel e impresión a PDF.

## Inicio rápido
Instalar JDK 17, Maven y Tomcat 9. Clonar el repositorio y seleccionar la rama `feature/backend` mientras se completa la integración. Ejecutar `mvn clean verify` desde la raíz y desplegar `target/BrokianPerformance.war`. Consultar el manual para crear la primera cuenta ADMIN.

## Calidad e integración continua
18 pruebas locales aprobadas (10 de integridad, 5 de contraseñas, 3 de calculadora). GitHub Actions ejecuta Maven con Java 17 y conserva resultados JUnit y WAR. El resultado local no equivale a cobertura total ni certificación de seguridad.

## Documentación
- [Instalación](docs/manual-instalacion.md)
- [Manual de usuario](docs/manual-usuario.md)
- [Arquitectura](docs/arquitectura.md)
- [Base de datos](docs/base-de-datos.md)
- [Pruebas](docs/pruebas.md)
- [Cambios](CHANGELOG.md)

## Contribución
Crear una rama feature desde develop, realizar cambios, ejecutar `mvn clean verify`, subir la rama y abrir un pull request hacia develop. Revisar CI antes de integrar a main. No subir contraseñas, bases reales ni datos personales.

## Estado
Prototipo funcional académico. Maven conserva la versión `1.0-SNAPSHOT`; la etiqueta final se decidirá después de revisar las publicaciones existentes. Pendientes: pruebas integrales de autorización, migración y revisión de seguridad para producción.
