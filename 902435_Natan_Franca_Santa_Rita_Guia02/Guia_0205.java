/*
 Guia_0205.java
 902435 - Natan Franca Santa Rita
 */

public class Guia_0205 {

    public static double bin2double(String x) {
        double decimal = 0, exp = 0;
        int cont = -1;
        boolean test = false;
        for(int i=0; i<x.length(); i++){
            if(x.charAt(i) == ','){
                test = true;
                cont = i;
                exp = i -1;
                i = x.length();
                
            }
        }

        if (!test) {
        exp = x.length() - 1;
        }
        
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

    public static String dbinEval(String bin1, char op, String bin2) {
        double x = bin2double(bin1);
        double y = bin2double(bin2);
        double resp = 0;
        switch(op){
            case '+':
                resp = x + y;
                break;
            case '-':
                resp = x - y;
                break;
            case '*':
                resp = x * y;
                break;
            case '/':
                resp = y != 0 ? x / y : 0;
                break;
            case '%':
                resp = (int) x % (int) y;
                break; 
            default:
                System.out.println("Operador Inválid0");
                break;
        }

        return double2bin(resp);
    }

    public static void main(String[] args) {
        System.out.println("Guia_0205-Tests");
        String[] valores1 = {"100,011", "1010,01", "101,101", "10101,01", "1101101"};
        String[] valores2 = {"10,01", "11,011", "10,101", "11,11", "1101"};
        char[] operadores = {'+', '-', '*', '/', '%'};
        int i = 0;
        char letra = 'a';

        for (String valor : valores1) {
            System.out.println(letra + ".) " + valor + "(2) " + operadores[i]+" " + valores2[i] + " (2) = " + dbinEval(valor, operadores[i], valores2[i]));
            letra++;
            i++;
        }
    }
}

// Teste e Resultados
// Guia 02 - Ex05c

/*
Guia_0205-Tests
a.) 100,011(2) + 10,01 (2) = 110.101
b.) 1010,01(2) - 11,011 (2) = 110.111
c.) 101,101(2) * 10,101 (2) = 1110.110001
d.) 10101,01(2) / 11,11 (2) = 101.10101010
e.) 1101101(2) % 1101 (2) = 101.0
*/