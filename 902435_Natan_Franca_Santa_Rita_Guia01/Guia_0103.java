/*
 Guia_0103.java
 902435 - Natan Franca Santa Rita
 */

public class Guia_0103 {

    public static String dec2bin(int x, int b) {
        if (x == 0) {
            return "0";
        }

        String num = "";

        while (x > 0) {
            int resto = x % b;
            if (resto >= 10) {
                num = (char) ('A' + (resto - 10)) + num;
            } else {
                num = resto + num;
            }
            x = x / b;
        }

        if (num.length() < 8) {
            int f = 8 - num.length();
            for (int i = 0; i < f; i++) {
                num = "0" + num;
            }
        }

        return num;
    }

    public static void main(String[] args) {
        System.out.println("Guia_0103-Tests");
        int[] valores = {49, 61, 77, 135, 763};
        int[] base = {4, 8, 16, 16, 16};
        int i = 0;
        char letra = 'a';

        for (int valor : valores) {
            System.out.println(letra + ".) " + valor + "(2) =  X(10)\nx = " + dec2bin(valor, base[i]) + "\n");
            letra++;
            i++;
        }
    }
}
// Teste e Resultados
// Guia 01 - Ex03c

/* Guia_0103-Tests
a.) 49(2) =  X(10)
x = 00000301

b.) 61(2) =  X(10)
x = 00000075

c.) 77(2) =  X(10)
x = 0000004D

d.) 135(2) =  X(10)
x = 00000087

e.) 763(2) =  X(10)
x = 000002FB
*/
