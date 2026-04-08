
/*
 Guia_0302.java
 902435 - Natan Franca Santa Rita
 */

public class Guia_0302 {

      public static String base2bin(int base, String x) {
        String num = "";
        int grupo = (int) (Math.log(base) / Math.log(2));
        String car = "0123456789ABCDEF";

        for (int i = 0; i < x.length(); i++) {
            char c = x.charAt(i);

            if (c == ',') {
                num += ",";
            }else{

            int dec = 0;
            char cM = (c >= 'a' && c <= 'z') ? (char) (c - 32) : c;
            for (int j = 0; j < car.length(); j++) {
                if (car.charAt(j) == cM) {
                    dec = j;
                    j = car.length();
                }
            }
            String bin = "";
            

            for (int k = 0; k < grupo; k++) {
                int bit = dec % 2;
                bin = bit + bin;
                dec = dec / 2;
            }
            num += bin;
        }
        }

        return num;
    }

    public static String C1(int length, String value, int basex) {
        String binario = base2bin(basex, value);
        while (binario.length() < length) {
            binario = '0' + binario;
        }

        String res = "";
        for (int i = 0; i < binario.length(); i++) {
            char bit = binario.charAt(i);
            bit = (bit == '0') ? '1' : '0';
            res += bit;
        }

        return (res);
    } // end C1 ( )

    public static String C2(int length, String value, int basex) {
        String c1 =  C1(length, value, basex);
        int j = -1;

        for(int i = length -1; i>=0; i--){
            if(c1.charAt(i) == '0'){
                j = i;
                i = -1;
            }
        }
        String res = "";
        for(int k = 0; k<j; k++){
         res += c1.charAt(k);     
        }
        res += '1';
        j++;
        for(; j<length;j++){
            res += '0';
        }
        

        return (res);
    } // end C2

    public static void main(String[] args) {
        System.out.println("Guia_0302-Tests");
        String[] valores = {"213", "D6", "312", "157", "8E"};
        int[] length = {6, 8, 6, 10, 8};
        int[] bases = {4, 16, 4, 8, 16};
        int i = 0;
        char letra = 'a';

        for (String valor : valores) {
            System.out.println(letra + ".) " + valor + "("+ bases[i] +") => " + base2bin(bases[i], valor)+"(2) => " + "C1 = " + C1(length[i], valor, bases[i]) + " => C2 = " + C2(length[i], valor, bases[i]));
            letra++;
            i++;
        }
    }
}

// Teste e Resultados
// Guia 03 - Ex02c

/*
Guia_0302-Tests
a.) 1010(2) => C1 = 110101 => C2 = 110110
b.) 1001(2) => C1 = 11110110 => C2 = 11110111
c.) 101001(2) => C1 = 010110 => C2 = 010111
d.) 101011(2) => C1 = 1010100 => C2 = 1010101
e.) 111010(2) => C1 = 11000101 => C2 = 11000110
*/
