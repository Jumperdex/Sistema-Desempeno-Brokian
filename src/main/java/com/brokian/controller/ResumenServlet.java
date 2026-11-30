package com.brokian.controller;
import com.brokian.util.ConexionBD;
import javax.servlet.*;import javax.servlet.http.*;import javax.servlet.annotation.WebServlet;
import java.io.*;import java.sql.*;import java.time.*;import java.util.*;
@WebServlet({"/dashboard","/reportes"})
public class ResumenServlet extends HttpServlet {
 protected void doGet(HttpServletRequest r,HttpServletResponse s)throws IOException,ServletException{
 LocalDate hoy=LocalDate.now(); int mes=hoy.getMonthValue(),anio=hoy.getYear();
 try{if(r.getParameter("mes")!=null)mes=Integer.parseInt(r.getParameter("mes"));if(r.getParameter("anio")!=null)anio=Integer.parseInt(r.getParameter("anio"));if(mes<1||mes>12||anio<2000||anio>2100)throw new IllegalArgumentException();}catch(IllegalArgumentException ex){s.sendError(400,"Periodo invalido");return;}
 Integer propio=(Integer)r.getAttribute("asesorId"); String sql="SELECT e.id, CONCAT(e.nombre,' ',e.apellido) empleado,e.activo,"+
 "(SELECT COUNT(*) FROM ventas v WHERE v.empleado_id=e.id AND v.fecha>=? AND v.fecha<? AND v.estado='REGISTRADA') ventas,"+
 "(SELECT COALESCE(SUM(v.monto),0) FROM ventas v WHERE v.empleado_id=e.id AND v.fecha>=? AND v.fecha<? AND v.estado='REGISTRADA') monto,"+
 "(SELECT COUNT(*) FROM asistencia a WHERE a.empleado_id=e.id AND a.fecha>=? AND a.fecha<? AND a.estado IN ('PRESENTE','RETARDO')) presentes,"+
 "(SELECT COUNT(*) FROM asistencia a WHERE a.empleado_id=e.id AND a.fecha>=? AND a.fecha<? AND a.estado='FALTA') faltas,"+
 "(SELECT COUNT(*) FROM llamadas l WHERE l.empleado_id=e.id AND l.fecha>=? AND l.fecha<?) llamadas,"+
 "(SELECT COUNT(*) FROM citas c WHERE c.empleado_id=e.id AND c.fecha>=? AND c.fecha<? AND c.estado='REALIZADA') citas,"+
 "m.meta_ventas,m.meta_monto,m.meta_llamadas,m.meta_citas FROM empleados e LEFT JOIN metas m ON m.empleado_id=e.id AND m.mes=? AND m.anio=? "+(propio==null?"":"WHERE e.id="+propio)+" ORDER BY e.nombre,e.apellido";
 List<Map<String,String>> filas=new ArrayList<>();LocalDate inicio=LocalDate.of(anio,mes,1);
 try(Connection c=ConexionBD.getConnection();PreparedStatement p=c.prepareStatement(sql)){for(int i=1;i<=12;i+=2){p.setObject(i,inicio);p.setObject(i+1,inicio.plusMonths(1));}p.setInt(13,mes);p.setInt(14,anio);try(ResultSet rs=p.executeQuery()){while(rs.next()){Map<String,String> f=new LinkedHashMap<>();for(int i=1;i<=rs.getMetaData().getColumnCount();i++)f.put(rs.getMetaData().getColumnLabel(i).toLowerCase(Locale.ROOT),rs.getString(i));filas.add(f);}}}catch(SQLException e){throw new ServletException(e);}
 List<Integer> tendencia=new ArrayList<>(); List<String> periodos=new ArrayList<>();
 try(Connection c=ConexionBD.getConnection();PreparedStatement p=c.prepareStatement("SELECT COUNT(*) FROM ventas WHERE fecha>=? AND fecha<? AND estado='REGISTRADA'"+(propio==null?"":" AND empleado_id="+propio))){for(int i=5;i>=0;i--){LocalDate d=inicio.minusMonths(i);p.setObject(1,d);p.setObject(2,d.plusMonths(1));try(ResultSet rs=p.executeQuery()){rs.next();tendencia.add(rs.getInt(1));}periodos.add(d.getMonthValue()+"/"+d.getYear());}}catch(SQLException e){throw new ServletException(e);}
 r.setAttribute("tendencia",tendencia);r.setAttribute("periodos",periodos);r.setAttribute("filas",filas);r.setAttribute("mes",mes);r.setAttribute("anio",anio);r.setAttribute("reporte",r.getServletPath().equals("/reportes"));r.getRequestDispatcher("/WEB-INF/resumen.jsp").forward(r,s);
 }
}