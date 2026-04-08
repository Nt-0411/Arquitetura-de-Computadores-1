//
// Guia_0506.v - Ex 06
// Nome: Natan Fraça Santa Rita
// Matricula: 902435
//

module f06_nor (output s, input a, input b);

   wire nor_ab;
   wire nor_ab_a;
   wire nor_ab_b;
   wire nor_aba_abb;


    nor NOR1 (nor_ab, a, b);
    nor NOR2 (nor_ab_a, nor_ab, a);
    nor NOR3 (nor_ab_b, nor_ab, b);
    nor NOR4 (nor_aba_abb, nor_ab_a, nor_ab_b);
    nor NOR5 (s, nor_aba_abb, nor_aba_abb);

endmodule

// Verificar resultado
module f06_test (output s, input a, input b);
    assign s = a ^ b; // XOR
endmodule

// Módulo de testes
module test_06;
    reg x;
    reg y;
    wire s_nor, s_test;

    // Instanciar os módulos
    f06_nor moduloA (s_nor, x, y);
    f06_test  moduloB (s_test, x, y);

    initial begin: main
        $display("Guia_0506 - Natan Franca Santa Rita- 902435");
        $display("Test module: ((a ^ b) = a xor b)");
        $display(" x  y   s_nor  s_test");
        
        // testes
        $monitor("%2b %2b     %2b      %2b", x, y, s_nor, s_test);

           x = 1'b0; y = 1'b0;
        #1 x = 1'b0; y = 1'b1;
        #1 x = 1'b1; y = 1'b0;
        #1 x = 1'b1; y = 1'b1;
    end
endmodule //teste f06

// TESTE E RESULTADO
// GUIA_0506 - Exercicio 06

/*
Guia_0506 - Natan Franca Santa Rita- 902435
Test module: ((a ^ b) = a xor b)
 x  y   s_nor  s_test
 0  0      0       0
 0  1      1       1
 1  0      1       1
 1  1      0       0
 */