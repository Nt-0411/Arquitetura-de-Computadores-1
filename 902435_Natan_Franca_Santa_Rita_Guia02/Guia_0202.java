/*
 Guia_0202.java
 902435 - Natan Franca Santa Rita
 */

public class Guia_0202 {

    public static String double2bin(double x) {
        String bin = "";

        int y = (int) x;
        x = x - y;
        if (y == 0) {
            bin = "0";
        } else {
            while (y > 0) {
                int resto = y % 2;
                bin = resto + bin;
                y = y / 2;
            }
        }
        bin += '.';

        if (x == 0.0) {
            bin += "0";
        }// caso de numero sem casas decimais

        int limite = 8; // caso de dízima
        while (x > 0.0 && limite > 0) {
            x = x * 2;
            if (x >= 1) {
                bin += '1';
                x--;
            } else {
                bin += '0';
            }
            limite--;
        }

        return bin;
    }

    public static void main(String[] args) {
        System.out.println("Guia_0202-Tests");

        double[] valores = {0.625, 1.125, 2.25, 4.75, 5.875};
        char letra = 'a';

        for (double valor : valores) {
            System.out.println(letra + ".) " + valor + "(10) = " + "X(2)\nx = " + double2bin(valor) + "\n");
            letra++;
        }

    }
}

// Teste e Resultados
// Guia 02 - Ex02c

/*
Guia_0202-Tests
a.) 0.625(10) = X(2)
x = 0.101

b.) 1.125(10) = X(2)
x = 1.001

c.) 2.25(10) = X(2)
x = 10.01

d.) 4.75(10) = X(2)
x = 100.11

e.) 5.875(10) = X(2)
x = 101.111
*/
