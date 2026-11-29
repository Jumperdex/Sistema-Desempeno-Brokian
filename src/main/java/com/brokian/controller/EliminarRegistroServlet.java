package com.brokian.controller;

import com.brokian.modelo.Usuario;
import com.brokian.util.ConexionBD;
import java.io.IOException;
import java.sql.*;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/eliminar-registro")
public class EliminarRegistroServlet extends HttpServlet {
    private static final Map<String,String> TOKENS = Map.of(
        "empleados", "csrfEmpleados", "asistencia", "csrfIndicadores",
        "ventas", "csrfIndicadores", "metas", "csrfIndicadores",
        "llamadas", "csrfActividad", "citas", "csrfActividad",
        "vacaciones", "csrfActividad", "bajas", "csrfActividad");

    @Override protected void doPost(HttpServletRequest r, HttpServletResponse s)
            throws IOException, ServletException {
        HttpSession session = r.getSession(false);
        if (session == null || !(session.getAttribute("usuarioAutenticado") instanceof Usuario u)
                || !"ADMIN".equals(u.rol())) { s.sendError(403); return; }
        String modulo = r.getParameter("modulo");
        if (modulo == null || !TOKENS.containsKey(modulo)) { s.sendError(400); return; }
        Object token = session.getAttribute(TOKENS.get(modulo));
        if (token == null || !token.equals(r.getParameter("csrf"))) { s.sendError(403); return; }
        int id;
        try { id = Integer.parseInt(r.getParameter("id")); if (id <= 0) throw new NumberFormatException(); }
        catch (NumberFormatException e) { s.sendError(400); return; }
        String base = r.getContextPath() + "/" + modulo;
        try (Connection c = ConexionBD.getConnection()) {
            // The table name is restricted to the fixed allowlist above.
            // Foreign keys prevent deletion of employees with dependent records.
            try (PreparedStatement p = c.prepareStatement("DELETE FROM " + modulo + " WHERE id=? AND EXISTS (SELECT 1 FROM usuarios WHERE id=? AND rol='ADMIN' AND activo=TRUE)")) {
                p.setInt(1, id); p.setInt(2, u.id());
                s.sendRedirect(base + (p.executeUpdate() == 1 ? "?eliminado=1" : "?eliminarError=1"));
            }
        } catch (SQLException e) {
            if (e.getSQLState() != null && e.getSQLState().startsWith("23")) {
                s.sendRedirect(base + "?eliminarError=dependencias");
            } else { throw new ServletException(e); }
        }
    }
}
