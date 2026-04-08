
/*
 Guia_0304.java
 902435 - Natan Franca Santa Rita
 */
public class Guia_0304 {

    public static String base2bin(int base, String x) {
        String num = "";
        int grupo = (int) (Math.log(base) / Math.log(2));
        String car = "0123456789ABCDEF";

        for (int i = 0; i < x.length(); i++) {
            char c = x.charAt(i);

            if (c == ',') {
                num += ",";
            } else {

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
        if (base == 10) {
            num = String.valueOf(bin2dec(x));
            return num;
        } else {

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

    public static String baseEval(String bin1, char op, String bin2, int base1, int base2) {
        String b1 = base2bin(base1, bin1);
        String b2 = base2bin(base2, bin2);

        String Sint1 = "";
        String Sdouble1 = "";
        boolean isFrac = false;
        for (int i = 0; i < b1.length(); i++) {
            if (b1.charAt(i) == ',') {
                isFrac = true;
            } else if (!isFrac) {
                Sint1 += b1.charAt(i);
            } else {
                Sdouble1 += b1.charAt(i);
            }
        }

        String Sint2 = "";
        String Sdouble2 = "";
        isFrac = false;
        for (int i = 0; i < b2.length(); i++) {
            if (b2.charAt(i) == ',') {
                isFrac = true;
            } else if (!isFrac) {
                Sint2 += b2.charAt(i);
            } else {
                Sdouble2 += b2.charAt(i);
            }
        }

        int maxFrac = Sdouble1.length() > Sdouble2.length() ? Sdouble1.length() : Sdouble2.length();
        while (Sdouble1.length() < maxFrac) {
            Sdouble1 += "0";
        }
        while (Sdouble2.length() < maxFrac) {
            Sdouble2 += "0";
        }

        int maxInt = Sint1.length() > Sint2.length() ? Sint1.length() : Sint2.length();        
        maxInt++;
        while (Sint1.length() < maxInt) {
            Sint1 = "0" + Sint1;
        }
        while (Sint2.length() < maxInt) {
            Sint2 = "0" + Sint2;
        }

        String op1 = Sint1 + Sdouble1;
        String op2 = Sint2 + Sdouble2;

        String sumBin = "";
        int vai1 = 0;
        switch (op) {
            case '+':
                for (int i = op1.length() - 1; i >= 0; i--) {
                    int bitA = op1.charAt(i) - '0';
                    int bitB = op2.charAt(i) - '0';
                    int soma = vai1 + bitA + bitB;
                    sumBin = (soma % 2) + sumBin;
                    vai1 = soma / 2;
                }
                break;

            case '-':
                String bin2C2 = C2(op2.length(), op2);
                for (int i = op1.length() - 1; i >= 0; i--) {
                    int bitA = op1.charAt(i) - '0';
                    int bitB = bin2C2.charAt(i) - '0';
                    int soma = vai1 + bitA + bitB;
                    sumBin = (soma % 2) + sumBin;
                    vai1 = soma / 2;
                }
                break;

            case '*':
            case '/':
            case '%':
                System.out.println("Operador ainda não implementado"); // Implementar futuramente
                return "ERRO!!";
            default:
                System.out.println("Operador Inválid0");
                return "ERRO!!";
        }

        boolean isNeg = false;
        if (sumBin.charAt(0) == '1') {
            isNeg = true;
            sumBin = C2(sumBin.length(), sumBin);
        }

        if (maxFrac > 0) {
            String respVirgula = "";
            int posVirgula = sumBin.length() - maxFrac;
            for (int i = 0; i < sumBin.length(); i++) {
                if (i == posVirgula) {
                    respVirgula += ",";
                }
                respVirgula += sumBin.charAt(i);
            }
            sumBin = respVirgula;
        }

        String finalRes = dbin2base(base1, sumBin);

        String limpa = "";
        boolean achouNumero = false;
        for (int i = 0; i < finalRes.length(); i++) {
            char c = finalRes.charAt(i);
            if (c != '0' && c != ',') {
                achouNumero = true;
            }
            if (achouNumero || c == ',' || (i + 1 < finalRes.length() && finalRes.charAt(i + 1) == ',')) {
                limpa += c;
                achouNumero = true;
            }
            if (!achouNumero && i == finalRes.length() - 1) {
                limpa += c;
            }
        }

        if (isNeg) {
            return "-" + limpa;
        } else {
            return limpa;
        }

    }

    public static void imprimir5(){
        System.out.println("Guia_0305-Tests");
        String[] valores = {"110001", "101,1101", "132", "A72", "6D"};
        String[] valores1 = {"1011", "4,6", "7A", "1011101", "7E"};
        int[] bases = {2, 2, 4, 16, 16};  
        int[] bases1 = {2, 8, 16, 2, 16}; 
        int i = 0;
        char letra = 'a';

        for (String valor : valores) {
            String v1 = valores1[i];
            int b1 = bases[i];
            int b2 = bases1[i];
            String res = baseEval(valor, '-', v1, b1, b2); 
            System.out.println(letra + ".) " + valor + "(" + b1 + ") - " + v1 + "(" + b2 + ") = " + res + "(" + b1 + ")");
            letra++;
            i++;
        }
    }
    public static void main(String[] args) {
        System.out.println("Guia_0304-Tests");
        String[] valores = {"11011", "101,1001", "312", "754", "A85"};
        String[] valores1 = {"1101", "10,11", "123", "367", "C14"};
        int[] bases = {2, 2, 4, 8, 16};
        int i = 0;
        char letra = 'a';

        for (String valor : valores) {
            String v1 = valores1[i];
            int b = bases[i];
            String res = baseEval(valor, '-', v1, b, b);
            System.out.println(letra + ".) " + valor + "(" + b + ") - " + v1 + "(" + b + ") = " + res + "(" + b + ")");
            letra++;
            i++;
        }

        System.err.println("\n ------------------------------------------------------------------------- \n");
        imprimir5();
    }
}

// Teste e Resultados
// Guia 03 - Ex04c

/*
Guia_0304-Tests
a.) 11011(2) - 1101(2) = 1110(2)
b.) 101,1001(2) - 10,11(2) = 10,1101(2)
c.) 312(4) - 123(4) = 123(4)
d.) 754(8) - 367(8) = 365(8)
e.) A85(16) - C14(16) = -18F(16)

 -------------------------------------------------------------------------

Guia_0305-Tests
a.) 110001(2) - 1011(2) = 100110(2)
b.) 101,1101(2) - 4,6(8) = 1,0001(2)
c.) 132(4) - 7A(16) = -1130(4)
d.) A72(16) - 1011101(2) = A15(16)
e.) 6D(16) - 7E(16) = -11(16)
*/