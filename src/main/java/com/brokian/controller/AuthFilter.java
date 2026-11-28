package com.brokian.controller;
import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.*;
import java.io.IOException;
@WebFilter("/*")
public class AuthFilter implements Filter {
    public void doFilter(ServletRequest request,ServletResponse response,FilterChain chain) throws IOException,ServletException {
        HttpServletRequest req=(HttpServletRequest)request;HttpServletResponse res=(HttpServletResponse)response;
        String path=req.getServletPath();
        if(path.equals("/login.jsp")||path.equals("/login")||path.equals("/index.jsp")||path.isEmpty()||path.equals("/")||path.startsWith("/img/")||path.startsWith("/css/")||path.startsWith("/js/")){chain.doFilter(request,response);return;}
        HttpSession s=req.getSession(false);
        res.setHeader("Cache-Control","no-store");
        if(s==null||s.getAttribute("usuarioAutenticado")==null){res.sendRedirect(req.getContextPath()+"/login.jsp");return;}
        chain.doFilter(request,response);
    }
}
