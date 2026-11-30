package com.brokian.controller;
import com.brokian.dao.EmpleadoDAO;
import com.brokian.modelo.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;
import java.util.UUID;
@WebServlet("/empleados")
public class EmpleadoServlet extends HttpServlet {
 private final EmpleadoDAO dao=new EmpleadoDAO();
 private boolean editar(HttpServletRequest r){Object u=r.getSession().getAttribute("usuarioAutenticado");return u instanceof Usuario x && ("ADMIN".equals(x.rol())||"RH".equals(x.rol()));}
 protected void doGet(HttpServletRequest r,HttpServletResponse s)throws IOException,ServletException{try{dao.preparar();r.setAttribute("empleados",dao.listar());r.setAttribute("editar",editar(r));if(r.getSession().getAttribute("csrfEmpleados")==null)r.getSession().setAttribute("csrfEmpleados",UUID.randomUUID().toString());r.getRequestDispatcher("/WEB-INF/empleados.jsp").forward(r,s);}catch(SQLException e){throw new ServletException(e);}}
 private String campo(HttpServletRequest r,String n,int max,boolean obligatorio){String v=r.getParameter(n);v=v==null?"":v.trim();if(v.length()>max||(obligatorio&&v.isEmpty()))throw new IllegalArgumentException();return v;}
 protected void doPost(HttpServletRequest r,HttpServletResponse s)throws IOException,ServletException{r.setCharacterEncoding("UTF-8");Object token=r.getSession().getAttribute("csrfEmpleados");if(!editar(r)||token==null||!token.equals(r.getParameter("csrf"))){s.sendError(403);return;}try{dao.preparar();int id=Integer.parseInt(r.getParameter("id"));String a=r.getParameter("accion");if("guardar".equals(a)&&id>=0){String correo=campo(r,"correo",150,false);if(!correo.isEmpty()&&!correo.matches("[^\\s@]+@[^\\s@]+\\.[^\\s@]+"))throw new IllegalArgumentException();dao.guardar(new Empleado(id,campo(r,"nombre",100,true),campo(r,"apellido",100,true),correo,campo(r,"telefono",20,false),campo(r,"puesto",80,true),campo(r,"area",80,true),true));}else if(id>0&&("activar".equals(a)||"desactivar".equals(a))){dao.estado(id,"activar".equals(a));}else throw new IllegalArgumentException();s.sendRedirect(r.getContextPath()+"/empleados?ok=1");}catch(IllegalArgumentException e){s.sendRedirect(r.getContextPath()+"/empleados?error=1");}catch(SQLException e){throw new ServletException(e);}}
}
