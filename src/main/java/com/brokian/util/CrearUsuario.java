package com.brokian.util;
import com.brokian.dao.UsuarioDAO;
import java.io.Console;
import java.util.Arrays;
public class CrearUsuario {
    public static void main(String[] args) throws Exception {
        if(args.length!=3 || !java.util.Set.of("ADMIN","RH","LIDER").contains(args[2])) throw new IllegalArgumentException("Uso: nombre usuario ADMIN|RH|LIDER");
        Console console=System.console();
        if(console==null) throw new IllegalStateException("Ejecuta desde CMD con java.exe directamente.");
        char[] password=console.readPassword("Contrasena (minimo 12 caracteres): ");
        if(password==null || password.length<12) throw new IllegalArgumentException("Contrasena demasiado corta");
        try { InicializarBD.inicializar(); new UsuarioDAO().crear(args[0],args[1],new String(password),args[2]); System.out.println("Usuario creado correctamente."); }
        finally { Arrays.fill(password,'\0'); }
    }
}
