/*
 Guia_0204.java
 902435 - Natan Franca Santa Rita
 */

public class Guia_0204 {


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

    public static String dbin2base(int base, String x) {

        
        String num = "";
        int grupo = (int) (Math.log(base) / Math.log(2));
        int i = 0;
        String Sint = "";

        while (x.charAt(i) != ',') {
            Sint += x.charAt(i);
            i++;
        }
        i++;
        String Sdouble = "";
        for (; i < x.length(); i++) {
            Sdouble += x.charAt(i);
        }

        while (Sint.length() % grupo != 0) {
            Sint = "0" + Sint;
        }
        while (Sdouble.length() % grupo != 0 && Sdouble.length() > 0) {
            Sdouble = Sdouble + "0";
        }

        String c = "0123456789ABCDEF";

        int atual = 0;
        for (int j = 0; j < Sint.length(); j++) {
            int bit = Sint.charAt(j) - '0';

            atual = (atual * 2) + bit;

            if ((j + 1) % grupo == 0) {
                num += c.charAt(atual);
                atual = 0;
            }
        }

        if (Sdouble.length() > 0) {
            num += ",";
            atual = 0;

            for (int j = 0; j < Sdouble.length(); j++) {
                int bit = Sdouble.charAt(j) - '0';
                atual = (atual * 2) + bit;

                if ((j + 1) % grupo == 0) {
                    num += c.charAt(atual);
                    atual = 0;
                }
            }
        }

        return num;
    }

    public static String dbase2base(int base1, int base2, String x){
        String binario = base2bin(base1, x);
        String num = dbin2base(base2, binario);
        
        return num;
    }

    public static void main(String[] args) {
        System.out.println("Guia_0204-Tests");
        String[] valores = {"0,123", "0,3E4", "0,742", "3,1257", "B,4C15"};
        int[] bases1 = {4, 16, 8, 8, 16};
        int[] bases2 = {2, 4, 2, 4, 4};
        int i = 0;
        char letra = 'a';

        for (String valor : valores) {
            System.out.println(letra + ".) " + valor + " " + bases1[i] + " =  X(" + bases2[i] + ")\nx = " + dbase2base(bases1[i], bases2[i], valor) + "\n");
            letra++;
            i++;
        }
    }
}

// Teste e Resultados
// Guia 02 - Ex04c

/*
Guia_0204-Tests
a.) 0,123 4 =  X(2)
x = 00,011011

b.) 0,3E4 16 =  X(4)
x = 00,033210

c.) 0,742 8 =  X(2)
x = 000,111100010

d.) 3,1257 8 =  X(4)
x = 03,022233

e.) B,4C15 16 =  X(4)
x = 23,10300111
*/