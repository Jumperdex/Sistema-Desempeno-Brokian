
package com.brokian.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.io.IOException;

public class ConexionBD {

    private static final String RUTA = System.getProperty("user.home")
            + "/BrokianPerformance/datos";

    private static final String URL =
            "jdbc:h2:file:" + RUTA + "/brokian";

    private static final String USUARIO = "sa";
    private static final String PASSWORD = "";

    public static Connection getConnection() throws SQLException {

        try {
            Files.createDirectories(Path.of(RUTA));
            Class.forName("org.h2.Driver");

            return DriverManager.getConnection(
                    URL, USUARIO, PASSWORD
            );

        } catch (ClassNotFoundException | IOException e) {
            throw new SQLException(
                    "Error al conectar con la base de datos", e
            );
        }
    }

    public static void main(String[] args) {

        try (Connection conexion = getConnection()) {

            System.out.println("Conexion exitosa a H2");
            System.out.println("Base de datos: " + RUTA);

        } catch (SQLException e) {

            e.printStackTrace();

        }
    }
}
