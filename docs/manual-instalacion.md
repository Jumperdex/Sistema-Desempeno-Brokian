# Manual de instalación

## Requisitos
JDK 17 o compatible, Maven 3.9 recomendado, Tomcat 9 (Servlet 4, javax.servlet), Git y NetBeans opcional. No usar Tomcat 10 sin migrar los paquetes javax.

## Instalación
```bash
git clone https://github.com/Jumperdex/Sistema-Desempeno-Brokian.git
cd Sistema-Desempeno-Brokian
git checkout feature/backend
mvn clean verify
```
La rama indicada corresponde al desarrollo actual; cambiar a main cuando se integre la versión final. En NetBeans abrir como proyecto Maven, configurar Tomcat 9, ejecutar Clean and Build y Run. Alternativamente copiar el WAR de target a webapps de Tomcat. Abrir `http://localhost:8080/BrokianPerformance/` (ajustar puerto y contexto si difieren).

## Primera cuenta
Con Tomcat detenido, desde CMD en Windows y con Java 17 en PATH, ejecutar:
```cmd
java -cp "target\classes;%USERPROFILE%\.m2\repository\com\h2database\h2\2.3.232\h2-2.3.232.jar" com.brokian.util.CrearUsuario "Administrador" admin ADMIN
```
Introducir contraseña de al menos 12 caracteres. No repetir si ya existe admin. El resto de cuentas se crean desde Usuarios. La inicialización verifica las nueve tablas y aplica la migración de roles.

## Datos y respaldo
H2 guarda `brokian.mv.db` en `~/BrokianPerformance/datos/`, bajo el usuario del sistema que ejecuta Java. Detener Tomcat y cerrar otras conexiones antes de copiar el archivo a un lugar seguro. Para restaurar, detener servicios y conservar primero una copia del archivo actual. No publicar el archivo en GitHub.

## Diagnóstico
- Puerto ocupado: revisar configuración de Tomcat.
- Error de versión Java: revisar JAVA_HOME y `mvn -version`.
- Tabla inexistente: comprobar JDBC URL; `jdbc:h2:~/BrokianPerformance/datos/brokian;IFEXISTS=TRUE`.
- H2 local usa sa y contraseña vacía en esta versión; restringir acceso al equipo y cambiar configuración antes de producción.
