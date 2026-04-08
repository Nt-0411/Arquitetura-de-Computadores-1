/*
 Guia_0101.java
 902435 - Natan Franca Santa Rita
 */

public class Guia_0101 {

    public static String dec2bin(int x) {
        if (x == 0) {
            return "0";
        }

        String binario = "";

        while (x > 0) {
            int resto = x % 2;
            binario = resto + binario;
            x = x / 2;
        }

        if (binario.length() < 8) {
            int f = 8 - binario.length();
            for (int i = 0; i < f; i++) {
                binario = "0" + binario;
            }
        }

        return binario;
    }

    public static void main(String[] args) {
        System.out.println("Guia_0101-Tests");

        int[] valores = {27, 56, 753, 321, 366};
        char letra = 'a';

        for (int valor : valores) {
            System.out.println(letra + ".) " + valor + "(10) = " + "X(2)\nx = " + dec2bin(valor) + "\n");
            letra++;
        }

    }
}

// Teste e Resultados
// Guia 01 - Ex01c

/*
Guia_0101-Tests
a.) 27(10) = X(2)
x = 00011011

b.) 56(10) = X(2)
x = 00111000

c.) 753(10) = X(2)
x = 1011110001

d.) 321(10) = X(2)
x = 101000001

e.) 366(10) = X(2)
x = 101101110

*/
