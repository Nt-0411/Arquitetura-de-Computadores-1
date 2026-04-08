/*
 Guia_0102.java
 902435 - Natan Franca Santa Rita
 */

public class Guia_0102 {

    public static int bin2dec(String x) {
        int decimal = 0, exp = 0;
        for (int i = x.length() - 1; i >= 0; i--) {
            if (x.charAt(i) == '1') {
                decimal += Math.pow(2, exp);
            }
            exp++;
        }
        return decimal;
    }

    public static void main(String[] args) {
        System.out.println("Guia_0102-Tests");
        String[] valores = {"10010", "10101", "10110", "101011", "111011"};
        char letra = 'a';

        for (String valor : valores) {
            System.out.println(letra + ".) " + valor + "(2) =  X(10)\nx = " + bin2dec(valor) + "\n");
            letra++;
        }
    }
}

// Teste e Resultados
// Guia 01 - Ex02c

/*
Guia_0102-Tests
a.) 10010(2) =  X(10)
x = 18

b.) 10101(2) =  X(10)
x = 21

c.) 10110(2) =  X(10)
x = 22

d.) 101011(2) =  X(10)
x = 43

e.) 111011(2) =  X(10)
x = 59
 */
