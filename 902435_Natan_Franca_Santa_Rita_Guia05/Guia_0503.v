//
// Guia_0503.v - Ex 03
// Nome: Natan Fraça Santa Rita
// Matricula: 902435
//


module f03_nand (output s, input a, input b);

    wire not_b;
    wire nand_a_notb;
    
    nand NAND1 (not_b, b, b);
    nand NAND2 (nand_a_notb, a, not_b);
    nand NAND3 (s, nand_a_notb, nand_a_notb);

endmodule

// Verificar resultado
module f03_test (output s, input a, input b);
    assign s = ~(~a | b); 
endmodule

// Módulo de testes
module test_03;
    reg x;
    reg y;
    wire s_nand, s_test;

    // Instanciar os módulos
    f03_nand moduloA (s_nand, x, y);
    f03_test  moduloB (s_test, x, y);

    initial begin: main
        $display("Guia_0503 - Natan Franca Santa Rita- 902435");
        $display("Test module: (~( ~a | b ))");
        $display(" x  y   s_nand  s_test");
        
        // testes
        $monitor("%2b %2b     %2b      %2b", x, y, s_nand, s_test);

           x = 1'b0; y = 1'b0;
        #1 x = 1'b0; y = 1'b1;
        #1 x = 1'b1; y = 1'b0;
        #1 x = 1'b1; y = 1'b1;
    end
endmodule //teste f03

// TESTE E RESULTADO
// GUIA_0503 - Exercicio 03

/*
Guia_0503 - Natan Franca Santa Rita- 902435
Test module: (~( ~a | b ))
 x  y   s_nand  s_test
 0  0      0       0
 0  1      0       0
 1  0      1       1
 1  1      0       0
 */