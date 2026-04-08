/*
 Guia_0201.java
 902435 - Natan Franca Santa Rita
 */

public class Guia_0201 {

    public static double bin2double(String x) {
        double decimal = 0, exp;
        int cont = 0;
        while (x.charAt(cont) != ',') {
            cont++;
        }
        exp = cont - 1;

        for (int i = 0; i < x.length(); i++) {
            if (x.charAt(i) == '1') {
                decimal += Math.pow(2, exp);
            }
            exp--;
            if (i == cont) {
                exp++;
            }
        }

        return decimal;
    }

    public static void main(String[] args) {
        System.out.println("Guia_0201-Tests");
        String[] valores = {"0,00011", "0,01101", "0,10001", "1,01011", "10,10101"};
        char letra = 'a';

        for (String valor : valores) {
            System.out.println(letra + ".) " + valor + "(2) =  X(10)\nx = " + bin2double(valor) + "\n");
            letra++;
        }
    }
}

// Teste e Resultados
// Guia 02 - Ex01c

/*
Guia_0201-Tests
a.) 0,00011(2) =  X(10)
x = 0.09375

b.) 0,01101(2) =  X(10)
x = 0.40625

c.) 0,10001(2) =  X(10)
x = 0.53125

d.) 1,01011(2) =  X(10)
x = 1.34375

e.) 10,10101(2) =  X(10)
x = 2.65625
*/
