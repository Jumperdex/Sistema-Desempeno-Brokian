package com.brokian.util;
import javax.servlet.*;
import javax.servlet.annotation.WebListener;
@WebListener
public class InicioAplicacion implements ServletContextListener {
    public void contextInitialized(ServletContextEvent event){try{InicializarBD.inicializar();}catch(java.sql.SQLException e){throw new IllegalStateException("No se pudo inicializar H2",e);}}
}
