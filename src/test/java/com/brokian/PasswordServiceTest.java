package com.brokian;
import com.brokian.service.PasswordService;
import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;
class PasswordServiceTest {
 @Test void verificaCorrecta(){String p="PruebaSegura2026!"; assertTrue(PasswordService.verify(p,PasswordService.hash(p)));}
 @Test void rechazaIncorrecta(){assertFalse(PasswordService.verify("Incorrecta2026!",PasswordService.hash("PruebaSegura2026!")));}
 @Test void salAleatoria(){assertNotEquals(PasswordService.hash("PruebaSegura2026!"),PasswordService.hash("PruebaSegura2026!"));}
 @Test void noGuardaTextoPlano(){String p="PruebaSegura2026!";assertFalse(PasswordService.hash(p).contains(p));}
 @Test void rechazaHashInvalido(){assertFalse(PasswordService.verify("prueba","invalido"));}
}
