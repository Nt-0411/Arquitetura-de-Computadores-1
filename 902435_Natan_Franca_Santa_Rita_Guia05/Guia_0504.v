//
// Guia_0504.v - Ex 04
// Nome: Natan Fraça Santa Rita
// Matricula: 902435
//

module f04_nor (output s, input a, input b);
    wire not_a;
    wire not_b;
    wire nor_ab;
    
    nor NOR1 (not_a, a, a);
    nor NOR2 (not_b, b, b);
    nor NOR3 (nor_ab, not_a, not_b);
    nor NOR4 (s, nor_ab, nor_ab);

endmodule

// Verificar resultado
module f04_test (output s, input a, input b);
    assign s = ~(a & b); // NAND
endmodule

// Módulo de testes
module test_04;
    reg x;
    reg y;
    wire s_nor, s_test;

    // Instanciar os módulos
    f04_nor moduloA (s_nor, x, y);
    f04_test  moduloB (s_test, x, y);

    initial begin: main
        $display("Guia_0504 - Natan Franca Santa Rita- 902435");
        $display("Test module: ~(a & b)");
        $display(" x  y   s_nor  s_test");
        
        // testes
        $monitor("%2b %2b     %2b      %2b", x, y, s_nor, s_test);

           x = 1'b0; y = 1'b0;
        #1 x = 1'b0; y = 1'b1;
        #1 x = 1'b1; y = 1'b0;
        #1 x = 1'b1; y = 1'b1;
    end
endmodule //teste f04

// TESTE E RESULTADO
// GUIA_0504 - Exercicio 04

/*
Guia_0504 - Natan Franca Santa Rita- 902435
Test module:  ~(a & b)
 x  y   s_nor  s_test
 0  0      1       1
 0  1      1       1
 1  0      1       1
 1  1      0       0
 */