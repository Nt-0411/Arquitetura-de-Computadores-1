//
// Guia_0501.v - Ex 01
// Nome: Natan Fraça Santa Rita
// Matricula: 902435
//


module f01_nand (output s, input a, input b);

    wire not_a;
    wire not_b;
    wire nand_ab;
    
    nand NAND1 (not_a, a, a);
    nand NAND2 (not_b, b, b);
    nand NAND3 (nand_ab, not_a, not_b);
    nand NAND4 (s, nand_ab, nand_ab);

endmodule

// Verificar resultado
module f01_test (output s, input a, input b);
    assign s = ~a & ~b; 
endmodule

// Módulo de testes
module test_01;
    reg x;
    reg y;
    wire s_nand, s_test;

    // Instanciar os módulos
    f01_nand moduloA (s_nand, x, y);
    f01_test  moduloB (s_test, x, y);

    initial begin: main
        $display("Guia_0501 - Natan Franca Santa Rita- 902435");
        $display("Test module: (~a & ~b)");
        $display(" x  y   s_nand  s_test");
        
        // testes
        $monitor("%2b %2b     %2b      %2b", x, y, s_nand, s_test);

           x = 1'b0; y = 1'b0;
        #1 x = 1'b0; y = 1'b1;
        #1 x = 1'b1; y = 1'b0;
        #1 x = 1'b1; y = 1'b1;
    end
endmodule //teste f01

// TESTE E RESULTADO
// GUIA_0501 - Exercicio 01

/*
Guia_0501 - Natan Franca Santa Rita- 902435
Test module: (~a & ~b)
 x  y   s_nand  s_exp
 0  0      1       1
 0  1      0       0
 1  0      0       0
 1  1      0       0
 */