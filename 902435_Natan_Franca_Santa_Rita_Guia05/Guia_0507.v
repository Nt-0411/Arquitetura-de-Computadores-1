
//
// Guia_0507.v - Ex 07
// Nome: Natan Fraça Santa Rita
// Matricula: 902435
//


module f07_nand (output s, input a, input b);

  wire not_b;
  wire nand_ab;
  wire nand_ab_a;
  wire nand_ab_b;
  wire nand_aba_abb;

    nand NAND0 (not_b, b, b);
    nand NAND1 (nand_ab, a, not_b);
    nand NAND2 (nand_ab_a, nand_ab, a);
    nand NAND3 (nand_ab_b, nand_ab, not_b);
    nand NAND4 (nand_aba_abb, nand_ab_a, nand_ab_b);
    nand NAND5 (s, nand_aba_abb, nand_aba_abb);

endmodule

// Verificar resultado
module f07_test (output s, input a, input b);
    assign s =  ~ ( a ^ ~b ); // XNOR
endmodule

// Módulo de testes
module test_07;
    reg x;
    reg y;
    wire s_nand, s_test;

    // Instanciar os módulos
    f07_nand moduloA (s_nand, x, y);
    f07_test  moduloB (s_test, x, y);

    initial begin: main
        $display("Guia_0507 - Natan Franca Santa Rita- 902435");
        $display("Test module: ~ ( a ^ ~b ) = a xnor ~b");
        $display(" x  y   s_nand  s_test");
        
        // testes
        $monitor("%2b %2b     %2b      %2b", x, y, s_nand, s_test);

           x = 1'b0; y = 1'b0;
        #1 x = 1'b0; y = 1'b1;
        #1 x = 1'b1; y = 1'b0;
        #1 x = 1'b1; y = 1'b1;
    end
endmodule //teste f07

// TESTE E RESULTADO
// GUIA_0507 - Exercicio 07

/*
Guia_0507 - Natan Franca Santa Rita- 902435
Test module: ~ ( a ^ ~b ) = a xnor ~b
 x  y   s_nand  s_test
 0  0      0       0
 0  1      1       1
 1  0      1       1
 1  1      0       0
 */