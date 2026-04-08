
/*
 Guia_0301.java
 902435 - Natan Franca Santa Rita
 */

public class Guia_0301 {

    public static String C1(int length, String value) {

        while (value.length() < length) {
            value = '0' + value;
        }

        String res = "";
        for (int i = 0; i < value.length(); i++) {
            char bit = value.charAt(i);
            bit = (bit == '0') ? '1' : '0';
            res += bit;
        }

        return (res);
    } // end C1 ( )

    public static String C2(int length, String value) {
        String c1 =  C1(length, value);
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
        System.out.println("Guia_0301-Tests");
        String[] valores = {"1010", "1001", "101001", "101011", "111010"};
        int[] length = {6, 8, 6, 7, 8};
        int i = 0;
        char letra = 'a';

        for (String valor : valores) {
            System.out.println(letra + ".) " + valor + "(2) => " + "C1 = " + C1(length[i], valor) + " => C2 = " + C2(length[i], valor));
            letra++;
            i++;
        }
    }
}

// Teste e Resultados
// Guia 03 - Ex01c

/*
Guia_0301-Tests
a.) 1010(2) => C1 = 110101 => C2 = 110110
b.) 1001(2) => C1 = 11110110 => C2 = 11110111
c.) 101001(2) => C1 = 010110 => C2 = 010111
d.) 101011(2) => C1 = 1010100 => C2 = 1010101
e.) 111010(2) => C1 = 11000101 => C2 = 11000110
*/
