/*
 Guia_0104.java
 902435 - Natan Franca Santa Rita
 */

public class Guia_0104 {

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

        // if (num.length() < 8){
        //     int f = 8 - num.length();
        //     for(int i = 0; i<f; i++){
        //         num = "0" + num;
        //     }
        // }
        return num;
    }

    public static void main(String[] args) {
        System.out.println("Guia_0104-Tests");
        String[] valores = {"10101", "11000", "100101", "101101", "110101"};
        int[] bases = {4, 8, 16, 8, 4};
        int i = 0;
        char letra = 'a';

        for (String valor : valores) {
            System.out.println(letra + ".) " + valor + "(2) =  X(" + bases[i] + ")\nx = " + dec2bin(bin2dec(valor), bases[i]) + "\n");
            letra++;
            i++;
        }
    }
}

// Teste e Resultados
// Guia 01 - Ex04c

/* Guia_0104-Tests
a.) 10101(2) =  X(4)
x = 111

b.) 11000(2) =  X(8)
x = 30

c.) 100101(2) =  X(16)
x = 25

d.) 101101(2) =  X(8)
x = 55

e.) 110101(2) =  X(4)
x = 311
*/
