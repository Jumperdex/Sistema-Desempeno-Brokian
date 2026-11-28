package com.brokian.service;
import java.security.*;
import java.util.Base64;
import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.PBEKeySpec;
public final class PasswordService {
    private static byte[] derive(String password, byte[] salt) {
        PBEKeySpec spec = new PBEKeySpec(password.toCharArray(), salt, 600000, 256);
        try { return SecretKeyFactory.getInstance("PBKDF2WithHmacSHA256").generateSecret(spec).getEncoded(); }
        catch (GeneralSecurityException e) { throw new IllegalStateException(e); }
        finally { spec.clearPassword(); }
    }
    public static String hash(String password) {
        byte[] salt = new byte[16]; new SecureRandom().nextBytes(salt);
        return Base64.getEncoder().encodeToString(salt) + ":" + Base64.getEncoder().encodeToString(derive(password,salt));
    }
    public static boolean verify(String password, String stored) {
        try { String[] p = stored.split(":", -1); if(p.length != 2) return false;
            return MessageDigest.isEqual(derive(password,Base64.getDecoder().decode(p[0])),Base64.getDecoder().decode(p[1]));
        } catch (IllegalArgumentException e) { return false; }
    }
}
