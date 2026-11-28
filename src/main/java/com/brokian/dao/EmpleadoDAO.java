package com.brokian.dao;
import com.brokian.modelo.Empleado;
import com.brokian.util.ConexionBD;
import java.sql.*;
import java.util.*;
public class EmpleadoDAO {
 public void preparar() throws SQLException {try(var c=ConexionBD.getConnection();var s=c.createStatement()){s.executeUpdate("ALTER TABLE empleados ADD COLUMN IF NOT EXISTS area VARCHAR(80)");}}
 public List<Empleado> listar() throws SQLException {try(var c=ConexionBD.getConnection();var s=c.prepareStatement("SELECT * FROM empleados ORDER BY nombre, apellido");var r=s.executeQuery()){var l=new ArrayList<Empleado>();while(r.next())l.add(new Empleado(r.getInt("id"),r.getString("nombre"),r.getString("apellido"),r.getString("correo"),r.getString("telefono"),r.getString("puesto"),r.getString("area"),r.getBoolean("activo")));return l;}}
 public void guardar(Empleado e) throws SQLException {String sql=e.id()==0?"INSERT INTO empleados(nombre,apellido,correo,telefono,puesto,area) VALUES(?,?,?,?,?,?)":"UPDATE empleados SET nombre=?,apellido=?,correo=?,telefono=?,puesto=?,area=? WHERE id=?";try(var c=ConexionBD.getConnection();var s=c.prepareStatement(sql)){s.setString(1,e.nombre());s.setString(2,e.apellido());s.setString(3,e.correo());s.setString(4,e.telefono());s.setString(5,e.puesto());s.setString(6,e.area());if(e.id()!=0)s.setInt(7,e.id());s.executeUpdate();}}
 public void estado(int id,boolean activo)throws SQLException{try(var c=ConexionBD.getConnection();var s=c.prepareStatement("UPDATE empleados SET activo=? WHERE id=?")){s.setBoolean(1,activo);s.setInt(2,id);s.executeUpdate();}}
}
