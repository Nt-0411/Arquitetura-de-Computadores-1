/*
 Guia_0203.java
 902435 - Natan Franca Santa Rita
 */

public class Guia_0203 {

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

    public static void main(String[] args) {
        System.out.println("Guia_0203-Tests");
        String[] valores = {"0,001011", "0,100011", "0,101100", "1,110010", "1101,1001"};
        int[] bases = {4, 8, 16, 8, 16};
        int i = 0;
        char letra = 'a';

        for (String valor : valores) {
            System.out.println(letra + ".) " + valor + "(2) =  X(" + bases[i] + ")\nx = " + dbin2base(bases[i], valor) + "\n");
            letra++;
            i++;
        }
    }
}

// Teste e Resultados
// Guia 02 - Ex03c

/*
Guia_0203-Tests
a.) 0,001011(2) =  X(4)
x = 0,023

b.) 0,100011(2) =  X(8)
x = 0,43

c.) 0,101100(2) =  X(16)
x = 0,B0

d.) 1,110010(2) =  X(8)
x = 1,62

e.) 1101,1001(2) =  X(16)
x = D,9
 */
