package com.brokian.dao;
import com.brokian.modelo.Usuario;
import com.brokian.service.PasswordService;
import com.brokian.util.ConexionBD;
import java.sql.*;
public class UsuarioDAO {
    public Usuario autenticar(String usuario, String password) throws SQLException {
        try (Connection c=ConexionBD.getConnection(); PreparedStatement p=c.prepareStatement("SELECT id,nombre,usuario,password,rol FROM usuarios WHERE usuario=? AND activo=TRUE")) {
            p.setString(1,usuario);
            try(ResultSet r=p.executeQuery()) {
                if(r.next() && PasswordService.verify(password,r.getString("password")))
                    return new Usuario(r.getInt("id"),r.getString("nombre"),r.getString("usuario"),r.getString("rol"));
                return null;
            }
        }
    }
    public void crear(String nombre,String usuario,String password,String rol) throws SQLException {
        try(Connection c=ConexionBD.getConnection(); PreparedStatement p=c.prepareStatement("INSERT INTO usuarios(nombre,usuario,password,rol) VALUES(?,?,?,?)")) {
            p.setString(1,nombre);p.setString(2,usuario);p.setString(3,PasswordService.hash(password));p.setString(4,rol);p.executeUpdate();
        }
    }
}
