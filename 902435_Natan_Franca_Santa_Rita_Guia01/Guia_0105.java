/*
 Guia_0105.java
 902435 - Natan Franca Santa Rita
 */

public class Guia_0105 {

    public static String ASCII2hex(String asc) {
        int x;
        String hex = "";
        for (int i = 0; i < asc.length(); i++) {
            String tempHex = "";
            x = (int) asc.charAt(i);
            while (x > 0) {
                int resto = x % 16;
                if (resto >= 10) {
                    tempHex = (char) ('A' + (resto - 10)) + tempHex;
                } else {
                    tempHex = resto + tempHex;
                }
                x = x / 16;
            }
            hex = hex + tempHex + " ";

        }
        return hex;
    }

    public static String hex2ASCII(String hex) {
        String asc = "";
        String tempHex = "";

        hex += " ";
        for (int i = 0; i < hex.length(); i++) {
            char c = hex.charAt(i);

            if (c != ' ') {
                tempHex = tempHex + c;
            } else {
                int decimal = 0;
                int exp = 0;

                for (int j = tempHex.length() - 1; j >= 0; j--) {
                    char d = tempHex.charAt(j);
                    int valor;

                    if (d >= 'A' && d <= 'F') {
                        valor = 10 + (d - 'A');
                    } else if (d >= 'a' && d <= 'f') {
                        valor = 10 + (d - 'a');
                    } else {
                        valor = d - '0';
                    }

                    decimal += valor * Math.pow(16, exp);
                    exp++;
                }
                asc = asc + (char) decimal;
                tempHex = "";
            }
        }
        return asc;
    }

    public static String dec2bin(int x) {
        if (x == 0) {
            return "0";
        }

        String binario = "";

        while (x > 0) {
            int resto = x % 2;
            binario = resto + binario;
            x = x / 2;
        }

        if (binario.length() < 8) {
            int f = 8 - binario.length();
            for (int i = 0; i < f; i++) {
                binario = "0" + binario;
            }
        }

        return binario;
    }

    public static String ASCII2bin(String asc) {
        String binario = "";
        for (int i = 0; i < asc.length(); i++) {
            int c = (int) asc.charAt(i);
            binario = binario + dec2bin(c) + " ";
        }

        return binario;
    }

    public static int toDecimal(String num, int b) {
        int decimal = 0;
        int exp = 0;

        for (int i = num.length() - 1; i >= 0; i--) {
            char c = num.charAt(i);
            int temp = 0;
            if (c >= '0' && c <= '9') {
                temp = c - 48;

            } else if (c >= 'A' && c <= 'F') {
                temp = 10 + (c - 'A');
            } else if (c >= 'a' && c <= 'f') {
                temp = 10 + (c - 'a');
            } else {
            }

            decimal += temp * Math.pow(b, exp);
            exp++;
        }

        return decimal;
    }

    public static String toASCII(String x, int b) {
        String asc = "";
        String temp = "";

        x += " ";
        for (int i = 0; i < x.length(); i++) {
            char c = x.charAt(i);

            if (c != ' ') {
                temp += c;
            } else {
                char s = (char) toDecimal(temp, b);
                asc += s;
                temp = "";
            }
        }

        return asc;
    }

    public static void main(String[] args) {
        System.out.println("Guia_0105-Tests");
        String[] valores = {"PUC-Minas", "2026-01"};
        String c = "Minas Gerais";
        String d = "115 101 116 110 101";
        String e = "54 61 72 64 65";
        char letra = 'a';

        for (String valor : valores) {
            System.out.println(letra + ".) " + valor + " = " + ASCII2hex(valor) + "(16)");
            letra++;

        }

        System.out.println("c.) Minas Gerais = " + ASCII2bin(c) + " (2)");
        System.out.println("d.) 115 101 116 110 101(8) = " + toASCII(d, 8));
        System.out.println("e.) 84 61 72 64 65(16) = " + toASCII(e, 16));
    }
}

// Teste e Resultados
// Guia 01 - Ex05c
/*
Guia_0105-Tests
a.) PUC-Minas = 50 55 43 2D 4D 69 6E 61 73 (16)
b.) 2026-01 = 32 30 32 36 2D 30 31 (16)
c.) Minas Gerais = 01001101 01101001 01101110 01100001 01110011 00100000 01000111 01100101 01110010 01100001 01101001 01110011  (2)
d.) 115 101 116 110 101(8) = MANHA
e.) 84 61 72 64 65(16) = Tarde
 */
