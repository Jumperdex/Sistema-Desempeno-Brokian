package com.brokian.controller;
import javax.servlet.*;import javax.servlet.annotation.WebFilter;import javax.servlet.http.*;import java.io.*;import java.sql.*;import java.util.*;import com.brokian.modelo.Usuario;import com.brokian.util.ConexionBD;
@WebFilter("/*") public class AuthFilter implements Filter {
 public void doFilter(ServletRequest request,ServletResponse response,FilterChain chain)throws IOException,ServletException{
 HttpServletRequest r=(HttpServletRequest)request;HttpServletResponse s=(HttpServletResponse)response;String p=r.getServletPath();
 if(Set.of("/login.jsp","/login","/index.jsp","","/").contains(p)||p.startsWith("/img/")||p.startsWith("/css/")||p.startsWith("/js/")){chain.doFilter(request,response);return;}
 s.setHeader("Cache-Control","no-store");HttpSession session=r.getSession(false);if(session==null||!(session.getAttribute("usuarioAutenticado") instanceof Usuario u)){s.sendRedirect(r.getContextPath()+"/login.jsp");return;}
 try(Connection c=ConexionBD.getConnection();PreparedStatement q=c.prepareStatement("SELECT u.nombre,u.usuario,u.rol,u.empleado_id,e.activo FROM usuarios u LEFT JOIN empleados e ON e.id=u.empleado_id WHERE u.id=? AND u.activo=TRUE")){q.setInt(1,u.id());try(ResultSet rs=q.executeQuery()){if(!rs.next()||!u.rol().equals(rs.getString(3))||(u.rol().equals("ASESOR")&&!rs.getBoolean(5))){session.invalidate();s.sendRedirect(r.getContextPath()+"/login.jsp");return;}if(u.rol().equals("ASESOR"))r.setAttribute("asesorId",rs.getInt(4));}}catch(SQLException e){throw new ServletException(e);}
 if(p.equals("/usuarios")&&!u.rol().equals("ADMIN")){s.sendError(403);return;}
 if(u.rol().equals("ASESOR")&&!Set.of("/dashboard","/dashboard.jsp","/ventas","/ventas.jsp","/llamadas","/citas","/metas","/metas.jsp","/asistencia","/asistencia.jsp","/logout","/mi-cuenta").contains(p)){s.sendError(403);return;}
 chain.doFilter(request,response);
 }}