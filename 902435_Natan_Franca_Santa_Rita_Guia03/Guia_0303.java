
/*
 Guia_0303.java
 902435 - Natan Franca Santa Rita
 */
public class Guia_0303 {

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

    public static String dbin2base(int base, String x) {
        String num = "";
         if(base == 10){
            num = String.valueOf(bin2dec(x));
            return  num;
         }else{

        int grupo = (int) (Math.log(base) / Math.log(2));
        int i = 0;
        String Sint = "";
        String Sdouble = "";


        while (i < x.length() && x.charAt(i) != ',') {
            Sint += x.charAt(i);
            i++;
        }

        if (i < x.length() && x.charAt(i) == ',') {
            i++;
        }
        
        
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
    }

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
        String c1 = C1(length, value);
        int j = -1;

        for (int i = length - 1; i >= 0; i--) {
            if (c1.charAt(i) == '0') {
                j = i;
                i = -1;
            }
        }
        String res = "";
        for (int k = 0; k < j; k++) {
            res += c1.charAt(k);
        }
        res += '1';
        j++;
        for (; j < length; j++) {
            res += '0';
        }

        return (res);
    } // end C2

    public static void main(String[] args) {
        System.out.println("Guia_0303-Tests");
        String[] valores = {"10111", "110101", "100100", "1011011", "1111101"};
        int[] bases = {10, 10, 2, 2, 16};
        int i = 0;
        char letra = 'a';

        for (String valor : valores) {
            String x = C2(valor.length(), valor);
            System.out.println(letra + ".) " + valor + "(2) => " + "C2 = " + x+" => +" 
            +dbin2base(bases[i], x) +"("+ bases[i]+ ") => +" + bin2dec(x) + "(10)") ;
            letra++;
            i++;
        }
    }
}

// Teste e Resultados
// Guia 03 - Ex03c

/*
Guia_0303-Tests
a.) 10111(2) => C2 = 01001 => +9(10) => +9(10)
b.) 110101(2) => C2 = 001011 => +11(10) => +11(10)
c.) 100100(2) => C2 = 011100 => +011100(2) => +28(10)
d.) 1011011(2) => C2 = 0100101 => +0100101(2) => +37(10)
e.) 1111101(2) => C2 = 0000011 => +03(16) => +3(10)
 */
