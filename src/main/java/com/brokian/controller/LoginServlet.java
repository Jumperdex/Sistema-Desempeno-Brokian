package com.brokian.controller;
import com.brokian.dao.UsuarioDAO;
import com.brokian.modelo.Usuario;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;
@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req,HttpServletResponse res) throws ServletException,IOException {
        req.setCharacterEncoding("UTF-8");
        String u=req.getParameter("usuario"), p=req.getParameter("password");
        try {
            Usuario user=(u==null || p==null || u.length()>50 || p.length()>256)?null:new UsuarioDAO().autenticar(u.trim(),p);
            if(user==null){ req.setAttribute("errorLogin",true); req.getRequestDispatcher("/login.jsp").forward(req,res);return; }
            HttpSession old=req.getSession(false);if(old!=null)old.invalidate();
            HttpSession session=req.getSession(true);session.setAttribute("usuarioAutenticado",user);session.setMaxInactiveInterval(1800);
            res.sendRedirect(req.getContextPath()+"/dashboard.jsp");
        } catch(SQLException e){throw new ServletException("Error de autenticacion",e);}
    }
}
