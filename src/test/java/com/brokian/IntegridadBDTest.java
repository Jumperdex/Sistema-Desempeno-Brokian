package com.brokian;
import java.sql.*;
import java.nio.charset.StandardCharsets;
import java.util.UUID;
import org.junit.jupiter.api.*;
import static org.junit.jupiter.api.Assertions.*;
class IntegridadBDTest {
 Connection c;
 @BeforeEach void preparar() throws Exception {
  c=DriverManager.getConnection("jdbc:h2:mem:"+UUID.randomUUID(),"sa","");
  try(var in=getClass().getResourceAsStream("/schema-pruebas.sql")){
   assertNotNull(in); for(String sql:new String(in.readAllBytes(),StandardCharsets.UTF_8).split(";")) if(!sql.isBlank()) ejecutar(sql);
  }
  ejecutar("INSERT INTO empleados(id,nombre,apellido) VALUES(1,'Ana','Prueba')");
 }
 @AfterEach void cerrar() throws SQLException {if(c!=null)c.close();}
 void ejecutar(String sql) throws SQLException {try(Statement s=c.createStatement()){s.executeUpdate(sql);}}
 void rechazar(String sql){SQLException e=assertThrows(SQLException.class,()->ejecutar(sql));assertTrue(e.getSQLState().startsWith("23"));}
 @Test void ventaNegativa(){rechazar("INSERT INTO ventas(empleado_id,monto) VALUES(1,-1)");}
 @Test void ventaValida() throws SQLException {ejecutar("INSERT INTO ventas(empleado_id,monto) VALUES(1,250000.50)");try(var s=c.createStatement();var r=s.executeQuery("SELECT monto FROM ventas")){assertTrue(r.next());assertEquals(0,new java.math.BigDecimal("250000.50").compareTo(r.getBigDecimal(1)));}}
 @Test void asistenciaDuplicada() throws SQLException {String q="INSERT INTO asistencia(empleado_id,fecha) VALUES(1,DATE '2026-11-28')";ejecutar(q);rechazar(q);}
 @Test void vacacionesInvalidas(){rechazar("INSERT INTO vacaciones(empleado_id,fecha_inicio,fecha_fin) VALUES(1,DATE '2026-12-10',DATE '2026-12-01')");}
 @Test void mesInvalido(){rechazar("INSERT INTO metas(empleado_id,mes,anio) VALUES(1,13,2026)");}
 @Test void metaDuplicada() throws SQLException {String q="INSERT INTO metas(empleado_id,mes,anio) VALUES(1,11,2026)";ejecutar(q);rechazar(q);}
 @Test void empleadoInexistente(){rechazar("INSERT INTO ventas(empleado_id,monto) VALUES(999,100)");}
 @Test void rolInvalido(){rechazar("INSERT INTO usuarios(nombre,usuario,password,rol) VALUES('Prueba','p','hash','OTRO')");}
 @Test void rolesValidos() throws SQLException {for(String rol:new String[]{"ADMIN","RH","LIDER","ASESOR"}) ejecutar("INSERT INTO usuarios(nombre,usuario,password,rol) VALUES('Prueba','"+rol+"','hash','"+rol+"')");}
 @Test void vinculoDuplicado() throws SQLException {ejecutar("INSERT INTO usuarios(nombre,usuario,password,rol,empleado_id) VALUES('A','a','hash','ASESOR',1)");rechazar("INSERT INTO usuarios(nombre,usuario,password,rol,empleado_id) VALUES('B','b','hash','ASESOR',1)");}
}
